Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mfx7j-00071f-3g
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 10:35:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mfx7h-00071E-PE
	for grub-devel@gnu.org; Tue, 25 Aug 2009 10:35:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mfx7d-00070c-Dt
	for grub-devel@gnu.org; Tue, 25 Aug 2009 10:35:45 -0400
Received: from [199.232.76.173] (port=45863 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mfx7d-00070Z-59
	for grub-devel@gnu.org; Tue, 25 Aug 2009 10:35:41 -0400
Received: from moutng.kundenserver.de ([212.227.17.8]:60358)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mfx7c-0005I2-EX
	for grub-devel@gnu.org; Tue, 25 Aug 2009 10:35:40 -0400
Received: from [85.180.29.247] (e180029247.adsl.alicedsl.de [85.180.29.247])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1Mfx7Z0QAb-000md7; Tue, 25 Aug 2009 16:35:37 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d7ead6de0908241658t3e8754a6t812d9e103c8d5a4@mail.gmail.com>
References: <20090605173640.GW7367@riva.ucam.org>
	<d7ead6de0906051055k16a46bd9vbcbcd7f0abd31eb0@mail.gmail.com>
	<153689213.20090605201753@gmail.com>
	<1248619241.25072.19.camel@fz.local>
	<d7ead6de0907260920w23aae8ebn8a3aaf051bc590a@mail.gmail.com>
	<d7ead6de0907261429l1d3947c9w7462f2bd51458b5a@mail.gmail.com>
	<20090820164444.GB2856@thorin>
	<d7ead6de0908210430ue83861fk412b7ded9cad4bb4@mail.gmail.com>
	<20090823101446.GA4130@thorin> <20090824223611.GB25093@thorin>
	<d7ead6de0908241658t3e8754a6t812d9e103c8d5a4@mail.gmail.com>
Content-Type: text/plain
Date: Tue, 25 Aug 2009 16:35:36 +0200
Message-Id: <1251210936.2668.19.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.90 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/wsirlSPEwvUZ13NH/C+too6/GRXjqQEfUCSA
	6qtEh7edbGXJQm5OL7PGLlPzEg3VKyML5a0KckvuIYdXKjBF8b
	Ca+XQAsySRo3hs9UyHV0cZXuJLcp+qq
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Re[2]: 'password' command in GRUB 2?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 25 Aug 2009 14:35:46 -0000

Am Dienstag, den 25.08.2009, 01:58 +0200 schrieb Vladimir 'phcoder'
Serbinenko:
> On Tue, Aug 25, 2009 at 12:36 AM, Robert Millan<rmh@aybabtu.com>
> wrote:
> >
> > I had a look at grub_cmdline_get(), and it would need some
> restructuring in
> > order not to enforce static allocation.  I admit it doesn't make
> sense to
> > put this patch on hold because of it.
> >
> > Vladimir, please go ahead with your latest patch.  I will try to
> change
> > grub_cmdline_get() semantics later if I get some time.
> >
> Comitted. Beware that it needs more review and testing before
> considering it somewhat secure (well we don't really need to be more
> secure than firmware password unless we're firmware).
> Additionally using plaintext support (currently the only supported) is
> a bad practise. I'll look if I have time to implement a form of
> cryptographic password (e.g. scrypt) before 1.97 freeze. 

Does it has the same problem as CVE-2008-3896 published for grub-legacy?

http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2008-3896

-- 
Felix Zielcke
Proud Debian Maintainer



