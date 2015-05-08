Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yqfyj-0008Jy-3c
	for mharc-grub-devel@gnu.org; Fri, 08 May 2015 06:58:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56229)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yqfye-0008JQ-UW
	for grub-devel@gnu.org; Fri, 08 May 2015 06:57:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yqfyd-0005Bt-Oa
	for grub-devel@gnu.org; Fri, 08 May 2015 06:57:56 -0400
Received: from mail-wi0-x232.google.com ([2a00:1450:400c:c05::232]:38540)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yqfyd-0005BU-Eb
	for grub-devel@gnu.org; Fri, 08 May 2015 06:57:55 -0400
Received: by wiun10 with SMTP id n10so23002998wiu.1
	for <grub-devel@gnu.org>; Fri, 08 May 2015 03:57:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=Z1YRj35uhClyVsN6KS9fzw+2SUnGdWpL1VcUA8wc4Jc=;
	b=vItdbHCAc69CDEb0senXkZX6Sfs/4COEoZYHqoyLghKPn5FEg5oCM/0shnZPyWKOoM
	TH/zxw5z7O/B753cyIHyNnEMG4fgKqMfP7aM3Fl5sfiC+3ySkCPjZBP4D6Q1HASJdqgZ
	rl3oP18Imn9heurX1mG6sLD1jZb1X05oOQDdL6XLIsrMjN53/Zt+dr/MkBH0mFhf/Fr4
	c5RbdKzq6jIpRxbh6cD9Cp/8zlpHM/Ie/C9yn1hp4ibbB1TqjaVHb5ElXqyEl9XyCpAT
	92M3H/Fphn3wy39JdYahOfHiLyaHLxLIu/9TvZd3cn26incxao+Qb2gL4KVoCnLH90QI
	OW4Q==
MIME-Version: 1.0
X-Received: by 10.194.77.205 with SMTP id u13mr6091665wjw.48.1431082674161;
	Fri, 08 May 2015 03:57:54 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Fri, 8 May 2015 03:57:53 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Fri, 8 May 2015 03:57:53 -0700 (PDT)
In-Reply-To: <20150508100958.GA13979@aepfle.de>
References: <20150429154801.GA7715@aepfle.de>
	<CAEaD8JNkLUg5_k-VEerK39kyPVAuLBHEL93BryyiCVu7EwzRkg@mail.gmail.com>
	<20150429162800.GA32494@aepfle.de>
	<CAEaD8JONcdttsSYvNYNLEXedCqnGti8aMY2Hu+W9DQXaZ5h6Xg@mail.gmail.com>
	<20150429164921.GA9393@aepfle.de> <554B7A74.7010404@gmail.com>
	<20150507145426.GA26929@aepfle.de> <554B7DBA.8060501@gmail.com>
	<CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
	<554B830A.8040400@gmail.com> <20150508100958.GA13979@aepfle.de>
Date: Fri, 8 May 2015 12:57:53 +0200
Message-ID: <CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfcedb6700e6905158fe610
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::232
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
X-List-Received-Date: Fri, 08 May 2015 10:57:58 -0000

--047d7bfcedb6700e6905158fe610
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On May 8, 2015 12:10 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Thu, May 07, Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>
> > most other firmwares like EFI or BIOS look for boot image at hardcoded
> > place e.g. MBR or ESP at predefined locations or uses NVRAM. The troubl=
e
> > with passing this info from dom0 is that it's difficult to discover for
> > grub-install where to put image, in some cases this would even make
> > install impossible without modifying dom0. I feel like location which
> > changes all the time would create more confusion that hardcoded locatio=
n
> > (E.g. I ran grub-install but my system still uses old GRUB)
>
> What do you expect from grub-install in a PV guest? Whatever it does
> today its result will be a noop. All that needs to be done is to write
> /boot/grub2/grub.cfg. In a PV guest grub2 is the firmware (kernel=3D in
> domU.cfg), and the NVRAM is the cmdline (extra=3D in domU.cfg).
>
That's not the plan which is pushed by xen guys. They propose to make grub
stored on dom0 to just load grub from a predefined place in domU. This I.a.
allows easier upgrade of bootloader for distros as they don't have to worry
about dom0 having very old grub.
Also if cmdline is nvram then please tell me how to modify it from domU.
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bfcedb6700e6905158fe610
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On May 8, 2015 12:10 PM, &quot;Olaf Hering&quot; &lt;<a href=3D"mailto:olaf=
@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Thu, May 07, Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko wro=
te:<br>
&gt;<br>
&gt; &gt; most other firmwares like EFI or BIOS look for boot image at hard=
coded<br>
&gt; &gt; place e.g. MBR or ESP at predefined locations or uses NVRAM. The =
trouble<br>
&gt; &gt; with passing this info from dom0 is that it&#39;s difficult to di=
scover for<br>
&gt; &gt; grub-install where to put image, in some cases this would even ma=
ke<br>
&gt; &gt; install impossible without modifying dom0. I feel like location w=
hich<br>
&gt; &gt; changes all the time would create more confusion that hardcoded l=
ocation<br>
&gt; &gt; (E.g. I ran grub-install but my system still uses old GRUB)<br>
&gt;<br>
&gt; What do you expect from grub-install in a PV guest? Whatever it does<b=
r>
&gt; today its result will be a noop. All that needs to be done is to write=
<br>
&gt; /boot/grub2/grub.cfg. In a PV guest grub2 is the firmware (kernel=3D i=
n<br>
&gt; domU.cfg), and the NVRAM is the cmdline (extra=3D in domU.cfg).<br>
&gt;<br>
That&#39;s not the plan which is pushed by xen guys. They propose to make g=
rub stored on dom0 to just load grub from a predefined place in domU. This =
I.a. allows easier upgrade of bootloader for distros as they don&#39;t have=
 to worry about dom0 having very old grub.<br>
Also if cmdline is nvram then please tell me how to modify it from domU.<br=
>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bfcedb6700e6905158fe610--

