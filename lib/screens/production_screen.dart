import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../services/garage_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/garage_style_selector.dart';
import '../widgets/floor_material_selector.dart';
import '../widgets/wall_system_selector.dart';
import '../widgets/tool_storage_picker.dart';
import '../widgets/lighting_setup_picker.dart';
import '../widgets/layout_grid_editor.dart';
import '../models/garage_project_model.dart';
import 'result_screen.dart';
import 'dart:async';

class ProductionScreen extends StatefulWidget {
  const ProductionScreen({super.key});

  @override
  State<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends State<ProductionScreen> {
  int _currentStep = 0;
  bool _isUploading = false;
  bool _isGenerating = false;
  String? _imagePath;

  // Customization State
  String _selectedStyle = 'Luxury Car Garage';
  String _selectedFloor = 'Epoxy Floor';
  String _selectedWall = 'Painted Concrete';
  String _selectedStorage = 'Cabinet Storage';
  String _selectedLighting = 'LED Strip Lighting';
  double _spacingDensity = 0.5;
  double _storageEfficiency = 0.8;
  double _swipeReveal = 0.5;

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() => _currentStep++);
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Step ${_currentStep + 1} of 3'),
        backgroundColor: AppColors.background.withOpacity(0.5),
        border: null,
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildStepIndicator(),
            Expanded(
              child: _buildStepContent(),
            ),
            _buildNavigationButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: List.generate(3, (index) {
          final isActive = index <= _currentStep;
          return Expanded(
            child: Container(
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: isActive ? AppColors.accent : AppColors.secondarySurface,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildUploadStep();
      case 1:
        return _buildStylingStep();
      case 2:
        return _buildPreviewStep();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildUploadStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Upload Garage Photo',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.text),
          ),
          const SizedBox(height: 12),
          const Text(
            'Ensure clear structure, visible floor and walls for best results.',
            style: TextStyle(fontSize: 16, color: AppColors.textDim),
          ),
          const SizedBox(height: 32),
          GestureDetector(
            onTap: _mockUpload,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: _imagePath != null ? AppColors.accent : AppColors.secondarySurface,
                  width: 2,
                  style: _imagePath != null ? BorderStyle.solid : BorderStyle.none,
                ),
                image: null,
              ),
              child: _isUploading
                  ? const Center(child: CupertinoActivityIndicator(color: AppColors.accent))
                  : _imagePath == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(CupertinoIcons.camera_fill, size: 64, color: AppColors.accent),
                            const SizedBox(height: 16),
                            const Text('Capture or Upload Photo',
                                style: TextStyle(color: AppColors.text, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 8),
                            Text('Drag & drop or tap to browse',
                                style: TextStyle(color: AppColors.textDim, fontSize: 13)),
                          ],
                        )
                      : Container(
                        decoration: BoxDecoration(
                          color: AppColors.background.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: const Center(
                          child: Icon(CupertinoIcons.checkmark_circle_fill, size: 64, color: AppColors.accent),
                        ),
                      ),
            ),
          ),
        ],
      ),
    );
  }

  void _mockUpload() async {
    setState(() => _isUploading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _isUploading = false;
      _imagePath = 'mock_path_to_garage_image';
    });
  }

  Widget _buildStylingStep() {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        GarageStyleSelector(
          selectedStyle: _selectedStyle,
          onSelected: (val) => setState(() => _selectedStyle = val),
        ),
        FloorMaterialSelector(
          selectedMaterial: _selectedFloor,
          onSelected: (val) => setState(() => _selectedFloor = val),
        ),
        WallSystemSelector(
          selectedWall: _selectedWall,
          onSelected: (val) => setState(() => _selectedWall = val),
        ),
        ToolStoragePicker(
          selectedStorage: _selectedStorage,
          onSelected: (val) => setState(() => _selectedStorage = val),
        ),
        LightingSetupPicker(
          selectedLighting: _selectedLighting,
          onSelected: (val) => setState(() => _selectedLighting = val),
        ),
        LayoutGridEditor(
          density: _spacingDensity,
          efficiency: _storageEfficiency,
          onDensityChanged: (val) => setState(() => _spacingDensity = val),
          onEfficiencyChanged: (val) => setState(() => _storageEfficiency = val),
        ),
      ],
    );
  }

  Widget _buildPreviewStep() {
    if (_isGenerating) {
      return _buildGenerationAnimation();
    }

    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Review Design',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.text),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: AppColors.secondarySurface),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: Stack(
                        children: [
                          // After State
                          Container(
                            color: AppColors.secondarySurface,
                            child: const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(CupertinoIcons.checkmark_seal_fill, size: 48, color: AppColors.accent),
                                  SizedBox(height: 8),
                                  Text('PROPOSED DESIGN', style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ),
                          // Before State (Clipped)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: FractionallySizedBox(
                              widthFactor: _swipeReveal,
                              child: Container(
                                color: AppColors.surface,
                                child: const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(CupertinoIcons.camera_fill, size: 48, color: AppColors.textDim),
                                      SizedBox(height: 8),
                                      Text('ORIGINAL PHOTO', style: TextStyle(color: AppColors.textDim, fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Swipe handle line
                          Positioned(
                            left: (MediaQuery.of(context).size.width - 40) * _swipeReveal,
                            top: 0,
                            bottom: 0,
                            child: Container(
                              width: 2,
                              color: AppColors.accent,
                            ),
                          ),
                          // Swipe Slider Overlay
                          Positioned.fill(
                            child: CupertinoSlider(
                              value: _swipeReveal,
                              onChanged: (val) => setState(() => _swipeReveal = val),
                              activeColor: CupertinoColors.transparent,
                              thumbColor: CupertinoColors.transparent,
                            ),
                          ),
                          // Custom Thumb Handle
                          Positioned(
                            left: (MediaQuery.of(context).size.width - 40) * _swipeReveal - 15,
                            top: MediaQuery.of(context).size.height * 0.2,
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: const BoxDecoration(
                                color: AppColors.accent,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(CupertinoIcons.arrow_left_right, size: 16, color: AppColors.background),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            left: 0,
                            right: 0,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _buildBadge('92%', 'EFFICIENCY'),
                                const SizedBox(width: 12),
                                _buildBadge('HIGH', 'OPTIMIZATION'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildDesignSummary(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.accent.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Text(value, style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: AppColors.text, fontSize: 10, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildDesignSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          _summaryRow('Style', _selectedStyle),
          const SizedBox(height: 8),
          _summaryRow('Floor', _selectedFloor),
          const SizedBox(height: 8),
          _summaryRow('Storage', _selectedStorage),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textDim, fontSize: 14)),
        Text(value, style: const TextStyle(color: AppColors.text, fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildGenerationAnimation() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCinematicSequence(),
          const SizedBox(height: 40),
          const Text(
            'Building your garage...',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.text),
          ),
        ],
      ),
    );
  }

  Widget _buildCinematicSequence() {
    return SizedBox(
      width: 200,
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const CupertinoActivityIndicator(radius: 40, color: AppColors.accent),
          // Layered Text Animation to simulate cinematic steps
          StreamBuilder<int>(
            stream: Stream.periodic(const Duration(seconds: 1), (i) => i).take(4),
            builder: (context, snapshot) {
              String status = 'Initializing...';
              if (snapshot.hasData) {
                switch (snapshot.data) {
                  case 0: status = 'Mapping Grid...'; break;
                  case 1: status = 'Applying Flooring...'; break;
                  case 2: status = 'Installing Walls...'; break;
                  case 3: status = 'Configuring Storage...'; break;
                }
              }
              return Positioned(
                bottom: 0,
                child: AnimatedOpacity(
                  opacity: 1.0,
                  duration: const Duration(milliseconds: 500),
                  child: Text(status, style: const TextStyle(color: AppColors.accent, fontSize: 14, fontWeight: FontWeight.bold)),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    if (_isGenerating) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          if (_currentStep > 0)
            CupertinoButton(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              onPressed: _previousStep,
              child: const Icon(CupertinoIcons.arrow_left, color: AppColors.text),
            ),
          if (_currentStep > 0) const SizedBox(width: 12),
          Expanded(
            child: CupertinoButton(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(16),
              disabledColor: AppColors.secondarySurface,
              onPressed: (_currentStep == 0 && _imagePath == null) ? null : _handleNextAction,
              child: Text(
                _currentStep == 2 ? 'Generate Garage' : 'Continue',
                style: const TextStyle(color: AppColors.background, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleNextAction() {
    if (_currentStep < 2) {
      _nextStep();
    } else {
      _startGeneration();
    }
  }

  void _startGeneration() async {
    setState(() => _isGenerating = true);

    // Simulate generation sequence
    await Future.delayed(const Duration(seconds: 4));

    final newProject = GarageProject(
      title: 'New Garage Design',
      style: _selectedStyle,
      floorMaterial: _selectedFloor,
      wallSystem: _selectedWall,
      toolStorage: _selectedStorage,
      lightingSetup: _selectedLighting,
      efficiencyScore: 85 + (15 * _storageEfficiency),
      layoutOptimization: 80 + (20 * _spacingDensity),
      visualCleanliness: 90.0,
      functionalScore: 88.0,
      imagePath: _imagePath,
    );

    if (mounted) {
      Provider.of<GarageProvider>(context, listen: false).saveProject(newProject);
      Navigator.push(
        context,
        CupertinoPageRoute(builder: (context) => ResultScreen(project: newProject)),
      );

      // Reset state after a delay or when returning
      Timer(const Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            _isGenerating = false;
            _currentStep = 0;
            _imagePath = null;
          });
        }
      });
    }
  }
}
