Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KrxIo-0004bJ-1g
	for mharc-grub-devel@gnu.org; Mon, 20 Oct 2008 12:08:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KrxIm-0004al-RF
	for grub-devel@gnu.org; Mon, 20 Oct 2008 12:08:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KrxIl-0004aT-PW
	for grub-devel@gnu.org; Mon, 20 Oct 2008 12:08:16 -0400
Received: from [199.232.76.173] (port=44590 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KrxIl-0004aO-Ll
	for grub-devel@gnu.org; Mon, 20 Oct 2008 12:08:15 -0400
Received: from qb-out-1314.google.com ([72.14.204.175]:30297)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <k.007don@gmail.com>) id 1KrxIl-0002ip-NN
	for grub-devel@gnu.org; Mon, 20 Oct 2008 12:08:15 -0400
Received: by qb-out-1314.google.com with SMTP id f16so1745312qba.30
	for <grub-devel@gnu.org>; Mon, 20 Oct 2008 09:08:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=A0M8e0IssY8dIeTQekcgUEqiNujwGQzzlvHr5GHeD3w=;
	b=fWuqvEEu+hR5SjwtsCzxDYw7Oz50bLWNV8p4Fo6ENAFIBIHmuHhyuWwu7pb3FDZBCx
	loAoALwa72TJaA1CkDU9BLnaZLRrCq6V+FLAmHoDt8fSu2v9GhR8HL0cdvudTM2H+iWv
	vtosrs1FVTi0bmDb1ikrIBMsbFRXrSOOXodpw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=ug1zMQoqEy/eCtDTz5ydVyS4ZtS0TlyXAdKpRmtxXyYMYTxbgrzN8SU0B13qBj3Nh5
	yu51g2ZGzJyGZ5GW3ZnwOLGrMlO882ulZw/BRZ60MzYe8wrwrmZemlogBIMvhsVsqbTA
	3GnHe1VC7GvDRe2Z7dWiJG+mmsqX7kc1hDGp8=
Received: by 10.141.114.15 with SMTP id r15mr4940060rvm.164.1224518893313;
	Mon, 20 Oct 2008 09:08:13 -0700 (PDT)
Received: by 10.140.148.21 with HTTP; Mon, 20 Oct 2008 09:08:13 -0700 (PDT)
Message-ID: <8753f9c00810200908v4fbea230xced4a6e759bc3ca6@mail.gmail.com>
Date: Mon, 20 Oct 2008 21:38:13 +0530
From: "Donn Khanna" <k.007don@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1224513722.3603.13.camel@fz.local>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_70144_28542667.1224518893318"
References: <8753f9c00810200723g17a956ddk8256fdf633ad7872@mail.gmail.com>
	<1224513387.3603.11.camel@fz.local>
	<1224513722.3603.13.camel@fz.local>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Fwd: Boot Problem in Grub 1.96 ?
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
X-List-Received-Date: Mon, 20 Oct 2008 16:08:17 -0000

------=_Part_70144_28542667.1224518893318
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

How to install os-prober in fedora 9.
I have downloaded the package: os-prober_1.28_i386.deb

On Mon, Oct 20, 2008 at 8:12 PM, Felix Zielcke <fzielcke@z-51.de> wrote:

> Am Montag, den 20.10.2008, 16:36 +0200 schrieb Felix Zielcke:
> > Am Montag, den 20.10.2008, 19:53 +0530 schrieb Donn Khanna:
> > > I have Now Successfully installed grub version 1.96 and there's also
> > > the menu like in 0.97 to boot. I got this menu after running
> > > update-grub command. Now I updated the grub.cfg (similar to grub.conf
> > > in v 0.97) as per rules in the official documentation website:
> >
> > You should use the SVN version which is much more recent and bugfree
> > then the 1.96 release version from february
> > To generate grub.cfg you can use `grub-mkconfig -o /boot/grub/grub.cfg'
> > with SVN version or if you want to keep 1.96 release then with
> > `update-grub' script.
>
> Oh and you can install `os-prober' so windows gets added to grub.cfg
> too.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_70144_28542667.1224518893318
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">How to install os-prober in fedora 9.<br>I have downloaded the package: os-prober_1.28_i386.deb<br><br><div class="gmail_quote">On Mon, Oct 20, 2008 at 8:12 PM, Felix Zielcke <span dir="ltr">&lt;<a href="mailto:fzielcke@z-51.de">fzielcke@z-51.de</a>&gt;</span> wrote:<br>
<blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Am Montag, den 20.10.2008, 16:36 +0200 schrieb Felix Zielcke:<br>
<div class="Ih2E3d">&gt; Am Montag, den 20.10.2008, 19:53 +0530 schrieb Donn Khanna:<br>
&gt; &gt; I have Now Successfully installed grub version 1.96 and there&#39;s also<br>
&gt; &gt; the menu like in 0.97 to boot. I got this menu after running<br>
&gt; &gt; update-grub command. Now I updated the grub.cfg (similar to grub.conf<br>
&gt; &gt; in v 0.97) as per rules in the official documentation website:<br>
&gt;<br>
&gt; You should use the SVN version which is much more recent and bugfree<br>
&gt; then the 1.96 release version from february<br>
&gt; To generate grub.cfg you can use `grub-mkconfig -o /boot/grub/grub.cfg&#39;<br>
&gt; with SVN version or if you want to keep 1.96 release then with<br>
&gt; `update-grub&#39; script.<br>
<br>
</div>Oh and you can install `os-prober&#39; so windows gets added to grub.cfg<br>
too.<br>
<div><div></div><div class="Wj3C7c"><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div>

------=_Part_70144_28542667.1224518893318--


