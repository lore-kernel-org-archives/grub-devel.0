Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrmQN-0003LO-Kb
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 08:03:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48991)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrmQH-0003EH-FD
	for grub-devel@gnu.org; Mon, 11 May 2015 08:03:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrmQG-0003Ue-B6
	for grub-devel@gnu.org; Mon, 11 May 2015 08:03:01 -0400
Received: from mail-wi0-x234.google.com ([2a00:1450:400c:c05::234]:35170)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrmQG-0003UY-4a
	for grub-devel@gnu.org; Mon, 11 May 2015 08:03:00 -0400
Received: by widdi4 with SMTP id di4so102424095wid.0
	for <grub-devel@gnu.org>; Mon, 11 May 2015 05:02:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Ypbzv89+e1tB6wW5amdNLxalBfkla3czCZDGRDwpc2E=;
	b=Kk5LSlJgGTuujNjx61QkLnv3aMgWYrCjtCDicW5ZTrmEbhUNEpaWGDyJRnJ/MbW5J0
	2O/FTQD85SqQjt766eHCPweLIVF1sON295yKeISAnc1BVxVHoNMfPe5ukjLjOWBmnU5k
	BZAOspQZ1VQvhXVQdKh7lIZ8F12B4DYWZB1Q1EGbPxJ4nhAZESiUZWIyqNTeW1DYOMsa
	hJVS6F40Y4vdneVfRiNdaPPMdiXtZrOzA/ESqbQw+IP1tOqfNtTC3tqbMXpuevlKiaMR
	BWEpTlKIEx84o+k/lmO0aIpyfxXfEHXS2TBZSjfIBtnVmN3GNiBKzPM8FZCrt6ztXHsv
	H9ZQ==
MIME-Version: 1.0
X-Received: by 10.194.59.79 with SMTP id x15mr19184372wjq.81.1431345779194;
	Mon, 11 May 2015 05:02:59 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 05:02:59 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 05:02:59 -0700 (PDT)
In-Reply-To: <20150511115148.GA18883@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
	<20150511115148.GA18883@aepfle.de>
Date: Mon, 11 May 2015 14:02:59 +0200
Message-ID: <CAEaD8JPEOwexQOQWcf=CFv5PziBVnCd7QMn6cy7bw5=d5P4coA@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b8737aeb83eb80515cd28d6
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::234
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 May 2015 12:03:05 -0000

--047d7b8737aeb83eb80515cd28d6
Content-Type: text/plain; charset=UTF-8

On May 11, 2015 1:52 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
>
> >
> > On May 11, 2015 1:23 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
> > >
> > > On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
> > >
> > > > Do you really own all those installs to be able to speak on behalf
of all
> > of
> > > > them?
> > >
> > > Since there is zero upstream support for anything regarding grub xen
> > > distros are forced to provide their own grub-xen binary for dom0. This
> > > includes at least some script to do something useful within the very
> > > first grub-xen. So in this sense its up to whoever creates such dom0
> > > binary to handle variables as needed, and document the implemented
> > > features.
> > >
> > And your point is?
>
> That this patch gets in as is?
>
Well your argument doesn't say at all why no prefix is better than
separating namespaces
> How do you envison a way to select a boot device, or set debug=all or
> whatever a script may interpret?
>
Setting debug is a good example of abuse that would be sneaking in.
Variables set from command line need to have a prefix to indicate where
they come from.
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7b8737aeb83eb80515cd28d6
Content-Type: text/html; charset=UTF-8

<p dir="ltr"><br>
On May 11, 2015 1:52 PM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, May 11, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt; On May 11, 2015 1:23 PM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; On Mon, May 11, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Do you really own all those installs to be able to speak on behalf of all<br>
&gt; &gt; of<br>
&gt; &gt; &gt; &gt; them?<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Since there is zero upstream support for anything regarding grub xen<br>
&gt; &gt; &gt; distros are forced to provide their own grub-xen binary for dom0. This<br>
&gt; &gt; &gt; includes at least some script to do something useful within the very<br>
&gt; &gt; &gt; first grub-xen. So in this sense its up to whoever creates such dom0<br>
&gt; &gt; &gt; binary to handle variables as needed, and document the implemented<br>
&gt; &gt; &gt; features.<br>
&gt; &gt; &gt;<br>
&gt; &gt; And your point is?<br>
&gt;<br>
&gt; That this patch gets in as is?<br>
&gt;<br>
Well your argument doesn&#39;t say at all why no prefix is better than separating namespaces<br>
&gt; How do you envison a way to select a boot device, or set debug=all or<br>
&gt; whatever a script may interpret?<br>
&gt;<br>
Setting debug is a good example of abuse that would be sneaking in. Variables set from command line need to have a prefix to indicate where they come from.<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7b8737aeb83eb80515cd28d6--

