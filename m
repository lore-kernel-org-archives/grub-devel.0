Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnaQX-0003qS-RU
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 15:49:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41285)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnaQT-0003px-Um
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:49:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnaQS-0007Z0-NJ
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:49:05 -0500
Received: from mail-ie0-x231.google.com ([2607:f8b0:4001:c03::231]:64495)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnaQS-0007Yp-Dd
	for grub-devel@gnu.org; Mon, 02 Dec 2013 15:49:04 -0500
Received: by mail-ie0-f177.google.com with SMTP id tp5so21888316ieb.36
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 12:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=oUIPwQoIgTjZz3KJwq7jpxO9vHLgaagkdSNUgdUQcUQ=;
	b=JmYNM+aRksUJczKC1ZBpmK4z+NiH9n+qpmberEeWYraqpir/32zJmKrZMycn/0b8cP
	hcV16OURc/bfs8LDe66CcRq+lxTiAx/q6pAs5Yyy52HGwNUgz+MUdVqXO2iprg7Dv39T
	0ZMp3yvfZHq7WGKqSCeu1rwB7SXTsfaayApM/OKJPl1SKV7B83YvECEH2znNWvfhouNA
	mCX53fRo8EKmju+kj3tUcz3cEoq75n57gaDbY43szBVBnO/ksL9glpoiWwcojmNO5Io0
	8SmPGk0lNFrClaPS+7NdY0j1v89uRuIgdDpFfR5bMMfwCy8Fnw7EHtyWof6BfGOHY44v
	r5pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=oUIPwQoIgTjZz3KJwq7jpxO9vHLgaagkdSNUgdUQcUQ=;
	b=HCtKG8exiE6SfRvDlFyckqYb1ZY7XDP+erCoLcATmdRTVArGpoWKipIqlq8Z0DO/P6
	uFC3K/MBKvUQPdVSohOCj6qD4mFRbSYvGlo7O2L06xghSK4Dd6SUhaEHPs5elwKQdn3C
	Pn3OhoRz1wjnNPBg6E8PZuAmPhb+hOxdnC/q4xq9Cv+y6UfKnqg0DTux/2nWNosLOyZs
	SlHAwVXSggz/iTI/UAwF8MeIPDQnYQI0rbr0RFR79/idpX06GuqMTuRY2aI4CPdtJSMP
	CmlehPwvIRDsEW4JB1+OqaJBWogOt2K0Kq2m2D0IC5x/5rz23/1mOiMKX/4VHLj/mjjv
	o1xA==
X-Gm-Message-State: ALoCoQkwI98PQ8KMOBR4SRHu285WCrnBLhFhS3XvBqdqVWBr7LI/qweAPXsY/ZorJ2kLHfjR6TVr5LWgmfxcy4N4LNTi2Q1RKbWCy9OTBhRL9MuEs9HiegCFGtUVVGFWtDsXrGUcbdT+3mgrocrHl8Iacx4oUzYXGvllaMlYU9BwQJtJLEfsvzu+DyrdaPo1Mt0UNrjPpa4k
MIME-Version: 1.0
X-Received: by 10.50.225.39 with SMTP id rh7mr19962485igc.10.1386017343659;
	Mon, 02 Dec 2013 12:49:03 -0800 (PST)
Received: by 10.64.81.17 with HTTP; Mon, 2 Dec 2013 12:49:03 -0800 (PST)
In-Reply-To: <CAA91j0V1hSvDLtjNbvAxx1MOyVii1b0U7D6QJ05sBx2pDzu_YA@mail.gmail.com>
References: <1385423208-18212-1-git-send-email-jonmccune@google.com>
	<20131128213455.2aa3d691@opensuse.site>
	<CADtfRCVW1djg-y64f=cxRPOb156zAZwpWcp-zc=U8bt4+HJFWw@mail.gmail.com>
	<CAA91j0V1hSvDLtjNbvAxx1MOyVii1b0U7D6QJ05sBx2pDzu_YA@mail.gmail.com>
Date: Mon, 2 Dec 2013 12:49:03 -0800
Message-ID: <CADtfRCXSG=zToOXKuVM7WgF5XWUEBARAf3=mzCtAAStGY1BzDQ@mail.gmail.com>
Subject: Re: [PATCH v0] Require human interaction to go to normal shell if
	grub.cfg has a problem
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c3a8cc6bf72704ec934f58
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::231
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
X-List-Received-Date: Mon, 02 Dec 2013 20:49:07 -0000

--001a11c3a8cc6bf72704ec934f58
Content-Type: text/plain; charset=ISO-8859-1

On Mon, Dec 2, 2013 at 12:38 PM, Andrey Borzenkov <arvidjaar@gmail.com>wrote:

>
> I still do not quite understand how rebooting can fix the problem. The
> only case it may happen is when you have intermittent network issues
> where grub fails to read some file.
>

Ah, rebooting allows a machine to network boot, e.g., PXE boot using its
NIC.


> I have a feeling that you attempt to paper over some problem outside of
> grub.
>

This is somewhat true, in that grub's own commands should not get the
machine into a state where this functionality is useful.  But furthering
the real life example, users / administrators might make a mistake and
create a broken config.  If the machine is unattended, it seems reasonable
that the user might prefer for it to reboot.  Otherwise, it becomes
necessary to somehow cause a reboot out-of-band.  These out-of-band
solutions are generally proprietary and I think it's a good idea to have
support for avoiding them if desired.

Thanks,
-Jon

--001a11c3a8cc6bf72704ec934f58
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On M=
on, Dec 2, 2013 at 12:38 PM, Andrey Borzenkov <span dir=3D"ltr">&lt;<a href=
=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&g=
t;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex"><div class=3D""><div class=3D"h5"><br>
</div></div>I still do not quite understand how rebooting can fix the probl=
em. The<br>
only case it may happen is when you have intermittent network issues<br>
where grub fails to read some file.<br></blockquote><div><br></div>Ah, rebo=
oting allows a machine to network boot, e.g., PXE boot using its NIC.<div>=
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left-width:1px;border-left-color:rgb(204,204,204);border-left-styl=
e:solid;padding-left:1ex">

I have a feeling that you attempt to paper over some problem outside of gru=
b.<br></blockquote><div><br></div><div>This is somewhat true, in that grub&=
#39;s own commands should not get the machine into a state where this funct=
ionality is useful. =A0But furthering the real life example, users / admini=
strators might make a mistake and create a broken config. =A0If the machine=
 is unattended, it seems reasonable that the user might prefer for it to re=
boot. =A0Otherwise, it becomes necessary to somehow cause a reboot out-of-b=
and. =A0These out-of-band solutions are generally proprietary and I think i=
t&#39;s a good idea to have support for avoiding them if desired.</div>
<div><br></div><div><div>Thanks,</div><div>-Jon</div></div><div><br></div><=
/div></div></div>

--001a11c3a8cc6bf72704ec934f58--

