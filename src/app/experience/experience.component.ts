import { Component } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-experience',
  standalone: true,
  imports: [FormsModule, CommonModule],
  templateUrl: './experience.component.html',
  styleUrls: ['./experience.component.css']
})
export class ExperienceComponent {
  experiences: { title: string; company: string; period: string }[] = [];

  newJob = { title: '', company: '', period: '' };

  addExperience() {
    if (this.newJob.title && this.newJob.company && this.newJob.period) {
      this.experiences.push({ ...this.newJob });
      this.newJob = { title: '', company: '', period: '' }; // reset form
    }
  }
}
