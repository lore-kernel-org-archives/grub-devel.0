Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YqhqZ-0006XR-Vi
	for mharc-grub-devel@gnu.org; Fri, 08 May 2015 08:57:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60705)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqhqV-0006WI-L8
	for grub-devel@gnu.org; Fri, 08 May 2015 08:57:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqhqU-0004v8-Bb
	for grub-devel@gnu.org; Fri, 08 May 2015 08:57:39 -0400
Received: from mail-wi0-x22f.google.com ([2a00:1450:400c:c05::22f]:35697)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YqhqU-0004ux-1m
	for grub-devel@gnu.org; Fri, 08 May 2015 08:57:38 -0400
Received: by widdi4 with SMTP id di4so28734193wid.0
	for <grub-devel@gnu.org>; Fri, 08 May 2015 05:57:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Vez5UPYN55TtI7zZtY5mPaxA8l38c3tujfLPwNZ+p5w=;
	b=WHz+Rq2R8Ox818+CaXXZK6s/RhPsMorBb6VjXFsHReBMm3X19xA6u4paQD/qeMg3Rc
	YqdHVtVE8PX3blFt73T3bpIedtcyISbCXTymN4mrY+eq4dJfBB1CJ2vnFQmsV+bnlJmM
	wj6EUtSqYm0/ZThHHUWVstfiEL7I5fmn1DTEtz2uedmQ/EkHsBiSrFS54P5qVRd5Zcbt
	IBsyfEo5v9ZZXNbxT/6FCR7s4mpTOpOdojcTJAzu5BTayhJNC7X913tQ1xxqPHDBhEM4
	ktUdxf/RDvtfhvw3JMbu11vHPHDBed+UUaC/KamAB5nXq+gyTG3d0pBRsEs3IQRewgxV
	XJhw==
MIME-Version: 1.0
X-Received: by 10.194.82.38 with SMTP id f6mr6883270wjy.16.1431089856989; Fri,
	08 May 2015 05:57:36 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Fri, 8 May 2015 05:57:36 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Fri, 8 May 2015 05:57:36 -0700 (PDT)
In-Reply-To: <20150508114654.GA12411@aepfle.de>
References: <20150429164921.GA9393@aepfle.de> <554B7A74.7010404@gmail.com>
	<20150507145426.GA26929@aepfle.de> <554B7DBA.8060501@gmail.com>
	<CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
	<554B830A.8040400@gmail.com> <20150508100958.GA13979@aepfle.de>
	<CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
	<20150508111515.GA5612@aepfle.de>
	<CAA91j0WO0OOpdw6X0wLWFdM2iR=Lmt5TVqjguH=rGf-QgfnpGg@mail.gmail.com>
	<20150508114654.GA12411@aepfle.de>
Date: Fri, 8 May 2015 14:57:36 +0200
Message-ID: <CAEaD8JM=God85VzmXKLmSZZ4_ifHpmMa=f3E1Gx+N-+FFBcrUg@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf0bfc29151d005159192bb
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22f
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
X-List-Received-Date: Fri, 08 May 2015 12:57:41 -0000

--047d7bf0bfc29151d005159192bb
Content-Type: text/plain; charset=UTF-8

On May 8, 2015 1:58 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Fri, May 08, Andrei Borzenkov wrote:
>
> > On Fri, May 8, 2015 at 2:15 PM, Olaf Hering <olaf@aepfle.de> wrote:
> > > On Fri, May 08, Vladimir 'phcoder' Serbinenko wrote:
> > >
> > >> That's not the plan which is pushed by xen guys. They propose to
make grub
> > >> stored on dom0 to just load grub from a predefined place in domU.
This I.a.
> > >> allows easier upgrade of bootloader for distros as they don't have
to worry
> > >> about dom0 having very old grub.
> > >
> > > Thats news, where was that proposed and discussed?
> > http://xenbits.xen.org/docs/unstable/misc/x86-xenpv-bootloader.html
>
> That is chainloading, and in that sense at a different layer.
>
> The kernel= still looks just at the very first disk, or whatever disk is
> returned by "search -f /path". If grub2 would start to look at extra= it
> will be possible to select a configured disk.
>
> I just browsed the code today, grub_xen_start_page_addr->cmd_line is
> what /boot/chosen is in OF. Should be easy to add similar code to set
> variables found in that cmdline. Its then up to the scripts running in
> the binary referenced by kernel= to make use of such variables.
>
Last thing we want is to promote bad code to a more popular platform
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bf0bfc29151d005159192bb
Content-Type: text/html; charset=UTF-8

<p dir="ltr"><br>
On May 8, 2015 1:58 PM, &quot;Olaf Hering&quot; &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Fri, May 08, Andrei Borzenkov wrote:<br>
&gt;<br>
&gt; &gt; On Fri, May 8, 2015 at 2:15 PM, Olaf Hering &lt;<a href="mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; &gt; &gt; On Fri, May 08, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;&gt; That&#39;s not the plan which is pushed by xen guys. They propose to make grub<br>
&gt; &gt; &gt;&gt; stored on dom0 to just load grub from a predefined place in domU. This I.a.<br>
&gt; &gt; &gt;&gt; allows easier upgrade of bootloader for distros as they don&#39;t have to worry<br>
&gt; &gt; &gt;&gt; about dom0 having very old grub.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Thats news, where was that proposed and discussed?<br>
&gt; &gt; <a href="http://xenbits.xen.org/docs/unstable/misc/x86-xenpv-bootloader.html">http://xenbits.xen.org/docs/unstable/misc/x86-xenpv-bootloader.html</a><br>
&gt;<br>
&gt; That is chainloading, and in that sense at a different layer.<br>
&gt;<br>
&gt; The kernel= still looks just at the very first disk, or whatever disk is<br>
&gt; returned by &quot;search -f /path&quot;. If grub2 would start to look at extra= it<br>
&gt; will be possible to select a configured disk.<br>
&gt;<br>
&gt; I just browsed the code today, grub_xen_start_page_addr-&gt;cmd_line is<br>
&gt; what /boot/chosen is in OF. Should be easy to add similar code to set<br>
&gt; variables found in that cmdline. Its then up to the scripts running in<br>
&gt; the binary referenced by kernel= to make use of such variables.<br>
&gt;<br>
Last thing we want is to promote bad code to a more popular platform<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bf0bfc29151d005159192bb--

