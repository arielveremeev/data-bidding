#!/bin/bash

# List of components
components=("header" "summary" "experience" "contact")

for comp in "${components[@]}"; do
  mkdir -p $comp
  ts_file="$comp/$comp.component.ts"
  html_file="$comp/$comp.component.html"
  css_file="$comp/$comp.component.css"

  # Create TS file
  cat <<EOT > $ts_file
import { Component } from '@angular/core';

@Component({
  selector: 'app-$comp',
  standalone: true,
  templateUrl: './$comp.component.html',
  styleUrls: ['./$comp.component.css']
})
export class ${comp^}Component { }
EOT

  # Create HTML file
  echo "<h2>This is the $comp section</h2>" > $html_file

  # Create CSS file
  echo "h2 { color: steelblue; }" > $css_file
done

# Create app.component.ts
cat <<EOT > app.component.ts
import { Component } from '@angular/core';
import { HeaderComponent } from './header/header.component';
import { SummaryComponent } from './summary/summary.component';
import { ExperienceComponent } from './experience/experience.component';
import { ContactComponent } from './contact/contact.component';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [HeaderComponent, SummaryComponent, ExperienceComponent, ContactComponent],
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.css']
})
export class AppComponent { }
EOT

# Create app.component.html
cat <<EOT > app.component.html
<app-header></app-header>
<app-summary></app-summary>
<app-experience></app-experience>
<app-contact></app-contact>
EOT

# Create app.component.css
echo "body { font-family: Arial, sans-serif; }" > app.component.css

echo "✅ Components and app files created successfully!"
