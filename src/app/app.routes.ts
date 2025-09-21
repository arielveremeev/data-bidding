import { Routes } from '@angular/router';
import { HeaderComponent } from './header/header.component';
import { SummaryComponent } from './summary/summary.component';
import { ExperienceComponent } from './experience/experience.component';
import { ContactComponent } from './contact/contact.component';

export const routes: Routes = [
	{ path: '', redirectTo: 'header', pathMatch: 'full' },
	{ path: 'header', component: HeaderComponent },
	{ path: 'summary', component: SummaryComponent },
	{ path: 'experience', component: ExperienceComponent },
	{ path: 'contact', component: ContactComponent },
];
