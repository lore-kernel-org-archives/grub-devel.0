Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PkBfr-0000am-Mo
	for mharc-grub-devel@gnu.org; Tue, 01 Feb 2011 03:33:19 -0500
Received: from [140.186.70.92] (port=40534 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PkBfm-0000O8-8I
	for grub-devel@gnu.org; Tue, 01 Feb 2011 03:33:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <hansbkk@gmail.com>) id 1PkBfc-0000Ou-Gq
	for grub-devel@gnu.org; Tue, 01 Feb 2011 03:33:05 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:34103)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <hansbkk@gmail.com>) id 1PkBfc-0000Oo-CN
	for grub-devel@gnu.org; Tue, 01 Feb 2011 03:33:04 -0500
Received: by wyj26 with SMTP id 26so6875079wyj.0
	for <grub-devel@gnu.org>; Tue, 01 Feb 2011 00:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=jTWuAntV/3ErIqkHek8jthANV95Exlvb0cTpeO1Vy1o=;
	b=kYq9SrNEuk3cDscQmhfGiNxNjwTZ/3gXpdDsLAswjIZvtpE5QrtNMc1qG0AUMdpNP5
	UJpAs3f2NnC7oTnfFBtRT11B/PEVE1onifk/YSabM1/GrM0jO5la50sPu5X2YrU5lkWy
	lKE+/KfGYBmnsPEPcjgWKYW+PTn/qE521V0zY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=JRlbxe3858uA3zSDVQdtnVkouKQDymFxtpWJivMMKjlWRcXQ9/UFU91Q6bjuwmo4SL
	XNs2/ffvhzAmcru6lOUO4fePOdFaalmJovemGr3x5Tj0SDBMUM6fjSyWYHSFE5/EvTwP
	9KkAenEJAkkS7TLI3bJGlg02d8AIzaYXn8Q3w=
MIME-Version: 1.0
Received: by 10.216.174.69 with SMTP id w47mr329585wel.41.1296549182814; Tue,
	01 Feb 2011 00:33:02 -0800 (PST)
Received: by 10.216.16.40 with HTTP; Tue, 1 Feb 2011 00:33:02 -0800 (PST)
In-Reply-To: <AANLkTimNaKXsvOWW4t38Sk3np9uy-yh=KpXO7F16+VB=@mail.gmail.com>
References: <AANLkTimNaKXsvOWW4t38Sk3np9uy-yh=KpXO7F16+VB=@mail.gmail.com>
Date: Tue, 1 Feb 2011 15:33:02 +0700
Message-ID: <AANLkTi=7Ae7_cjVPHV=ZAnMyz38oAHN=S-VkKrPbWgSX@mail.gmail.com>
From: hansbkk@gmail.com
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.82.169
Subject: Re: Detecting GRUB stage1 and locating stage2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 Feb 2011 08:33:19 -0000

google boot-info-script

On Tue, Feb 1, 2011 at 9:54 AM, Jeff Tickle <jeff@jefftickle.com> wrote:
> Hello GRUB folks,
>
> While trying to figure out a recent failure in the Ubuntu installer on a
> buddy's computer, I found that it would be useful to have a utility that
> could look at the MBR of a specified block device, determine if it is
> looking at GRUBv1 or GRUBv2 or something else, and tell me where stage1
> thinks its stage2 is located, device and path.
>
> Is there already a utility that does this?=A0 I googled a good bit and fo=
und
> nothing.=A0 If not, I'm not afraid of playing with a little C and looking=
 at
> block devices.=A0 Does anyone have a clue where I might start?
>
> I found the string '/boot/grub' looking at my own /dev/hda at address 0x4=
1c,
> but I couldn't find anything that looked like a device such as (hd0,msdos=
0)
> or /dev/sda1 or anything like that.=A0 If anyone here could point me in t=
he
> right direction, I'd be glad to make this utility.
>
> -Jeff
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>

