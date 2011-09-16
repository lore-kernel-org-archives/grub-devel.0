Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R4RkK-0000tj-6E
	for mharc-grub-devel@gnu.org; Fri, 16 Sep 2011 02:17:56 -0400
Received: from eggs.gnu.org ([140.186.70.92]:46399)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1R4RkG-0000pJ-4r
	for grub-devel@gnu.org; Fri, 16 Sep 2011 02:17:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1R4RkF-0006Id-8a
	for grub-devel@gnu.org; Fri, 16 Sep 2011 02:17:52 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:43318)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1R4RkF-0006I2-1l
	for grub-devel@gnu.org; Fri, 16 Sep 2011 02:17:51 -0400
Received: by bkbzs2 with SMTP id zs2so3604721bkb.0
	for <grub-devel@gnu.org>; Thu, 15 Sep 2011 23:17:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=u/NFhkgoeKYsZN0shvlBoTDwTGqwjCUZG9MGFjyksS8=;
	b=uJdjdUEOxH5MFDaGdmvtoZ2VPMPHyuHeC8FVfB0m1omHuWwW8HKcXn62tnXko5TMEk
	QR2u4ASRxAvd1CkqK+VZf08Uv7uMyZo/gwyAdD1B11w11jOh9rnVRbuez39BkP6R07qt
	RuIHe+H0CkDtiAQNcY9kAi3uLPmNGOThOKjpM=
Received: by 10.204.151.17 with SMTP id a17mr199444bkw.366.1316153869190; Thu,
	15 Sep 2011 23:17:49 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.204.99.211 with HTTP; Thu, 15 Sep 2011 23:17:29 -0700 (PDT)
In-Reply-To: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Fri, 16 Sep 2011 11:47:29 +0530
Message-ID: <CAH0pPxREeV0D7xLsr6vBeonTjVNwkPo2gzLgi=GPeQfOYxt1_w@mail.gmail.com>
Subject: Re: Add prefix option to grub-mkconfig
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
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
X-List-Received-Date: Fri, 16 Sep 2011 06:17:53 -0000

On Mon, Aug 22, 2011 at 23:32, KESHAV P.R. <skodabenz@gmail.com> wrote:
> Hi,
> =C2=A0 =C2=A0 I made a small change to grub-mkconfig.in script to add
> GRUB_PREFIX option as an argument so that a single grub-mkconfig can
> be used to generate grub.cfg for both /boot/grub (with bios video
> modules being loaded) and /boot/efi/efi/grub (uefi video modules
> loaded in the config). Please review and apply it. Thanks in advance.
>
> Regards.
>
> Keshav
>
> PS: Patch attached.
>

Bump...

