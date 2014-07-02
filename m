Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1X2H9h-0007c5-Qb
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2014 05:48:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54728)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2H9f-0007bu-Jo
	for grub-devel@gnu.org; Wed, 02 Jul 2014 05:48:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2H9e-00046j-MB
	for grub-devel@gnu.org; Wed, 02 Jul 2014 05:48:43 -0400
Received: from mail-yk0-x236.google.com ([2607:f8b0:4002:c07::236]:40711)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1X2H9e-00046d-HW
	for grub-devel@gnu.org; Wed, 02 Jul 2014 05:48:42 -0400
Received: by mail-yk0-f182.google.com with SMTP id 19so6432633ykq.27
	for <grub-devel@gnu.org>; Wed, 02 Jul 2014 02:48:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=QHK6stnKht0bs48/+9zR7vHmqLzt0vm65b6DY+aWy2Q=;
	b=QBMzkPGOKnoPl67dv2psSlZTE0ualIifV60Y9EGO0QJfIBMkGgXlU5P8pO7OvKSZMG
	khMoNFj65X5gVL2i7+6FnLckgJ9GKxG6d1GoRn9dl3V4mfVAFgpgsGSL3icRuUliVkki
	GARF1QEvLWlBsOWnDWvbN6wDdaaFMZ5IfwljSFgRLPoK5Qp/fUGlOTCXj0C3q3ZBv+Si
	FI1RoXyfEB7vFgpjrc10p+0hoQvkwk+2lNrFlsxbHjY11INrnw2qhdvbFCO5SJ42QCt1
	qw2Bgk3Myc9is6zll+5ibW365b4UaoeKcJmjAHlvnfBVw58FYZBdgiEZXvftaT2ghiDn
	+Xhw==
MIME-Version: 1.0
X-Received: by 10.236.200.228 with SMTP id z64mr2701182yhn.140.1404294521916; 
	Wed, 02 Jul 2014 02:48:41 -0700 (PDT)
Received: by 10.170.43.70 with HTTP; Wed, 2 Jul 2014 02:48:41 -0700 (PDT)
Received: by 10.170.43.70 with HTTP; Wed, 2 Jul 2014 02:48:41 -0700 (PDT)
In-Reply-To: <20140702124650.683dd1a1@rsbsd.rsb>
References: <20140702124650.683dd1a1@rsbsd.rsb>
Date: Wed, 2 Jul 2014 11:48:41 +0200
Message-ID: <CAEaD8JO9xfvWVggZPSDWear8GfiE+oMBqVF1M2spXK5g_z4L6w@mail.gmail.com>
Subject: Re: Chainloadig from grub2 to isolinux
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf303f63e82390fd04fd32ccb1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::236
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
X-List-Received-Date: Wed, 02 Jul 2014 09:48:44 -0000

--20cf303f63e82390fd04fd32ccb1
Content-Type: text/plain; charset=UTF-8

GRUB has isolinux config parser.
On 2 Jul 2014 11:47, "Beeblebrox" <zaphod@berentweb.com> wrote:

> Is there a method to chainload from grub2 -> grub_older
> and grub2 -> isolinux?
>
> Most live-cd's use an isolinux configuration with many menu items
> embedded in the isolinux layer.
>
> Instead of spending time trying to guess at these, a chainload boot
> would be most helpful.
>
> Thanks and Regards.
>
> --
> FreeBSD_amd64_11-Current_RadeonKMS
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--20cf303f63e82390fd04fd32ccb1
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">GRUB has isolinux config parser.</p>
<div class=3D"gmail_quote">On 2 Jul 2014 11:47, &quot;Beeblebrox&quot; &lt;=
<a href=3D"mailto:zaphod@berentweb.com">zaphod@berentweb.com</a>&gt; wrote:=
<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
Is there a method to chainload from grub2 -&gt; grub_older<br>
and grub2 -&gt; isolinux?<br>
<br>
Most live-cd&#39;s use an isolinux configuration with many menu items<br>
embedded in the isolinux layer.<br>
<br>
Instead of spending time trying to guess at these, a chainload boot<br>
would be most helpful.<br>
<br>
Thanks and Regards.<br>
<br>
--<br>
FreeBSD_amd64_11-Current_RadeonKMS<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--20cf303f63e82390fd04fd32ccb1--

