Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QAZ2N-00055X-Ia
	for mharc-grub-devel@gnu.org; Thu, 14 Apr 2011 22:45:35 -0400
Received: from eggs.gnu.org ([140.186.70.92]:52273)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1QAZ2K-00055Q-HJ
	for grub-devel@gnu.org; Thu, 14 Apr 2011 22:45:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1QAZ2J-0005qU-Av
	for grub-devel@gnu.org; Thu, 14 Apr 2011 22:45:32 -0400
Received: from mail-pv0-f169.google.com ([74.125.83.169]:50639)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1QAZ2J-0005qF-6Q
	for grub-devel@gnu.org; Thu, 14 Apr 2011 22:45:31 -0400
Received: by pvg4 with SMTP id 4so1147750pvg.0
	for <grub-devel@gnu.org>; Thu, 14 Apr 2011 19:45:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=E4lJprpS4tNX9wxj57XDwn2hyF1GrobfDRgs4haeUk8=;
	b=Ce6doLdP46D+c4eQvNBLjFDQxIFtweM3aZGu4IAe6hoLbZE7RD3rGSjDcEWf0nfLtw
	Dzl2amMesKq5iXdjBcvVdXzgBUljvuSPqXQjvpdtDS3v359rGc5snV6Ctf9EHURJ0kJZ
	QYpr+/DB9sloedLGAYweQPFO760fznFFRZ4Wo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=x3mtNbyHubQqQEcHOyF67KlQoYIIfnHN5KTvEP8S+WuVU7zQiv+XUi/7j7VVAeh6q+
	6DDyVIjnu8hmUuoCwNZA2V6jNwVsj2GLL1Uda/PVbZ/wV/R1AyQsO0UUoQ7S9hBabLcI
	3hIrkfPNtc30hXbEGCjgho3XhLzzPvbK/kABU=
MIME-Version: 1.0
Received: by 10.68.50.133 with SMTP id c5mr1195444pbo.400.1302835528910; Thu,
	14 Apr 2011 19:45:28 -0700 (PDT)
Received: by 10.68.58.103 with HTTP; Thu, 14 Apr 2011 19:45:28 -0700 (PDT)
In-Reply-To: <4D9F38C9.3090203@gmail.com>
References: <775884.3554.qm@web120005.mail.ne1.yahoo.com>
	<4D9F38C9.3090203@gmail.com>
Date: Fri, 15 Apr 2011 10:45:28 +0800
Message-ID: <BANLkTimtBiZAf6D8P5RC=Mbwa_KFDbW2zA@mail.gmail.com>
Subject: Re: Grub2 EFI: Image loading from USB takes too long
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 74.125.83.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 15 Apr 2011 02:45:33 -0000

Hi,

I believe this is caused by the read algorithm of grub2. If the file
is continuous, grub legacy will read it in one pass, while grub2 will
break it up into small blocks, this will slow it down dramatically. I
haven't tested efi, but in bios mode, sometimes it takes twice as long
for grub2 to read the same file.

2011/4/9 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> On 06.04.2011 18:12, Aravind Srinivasan wrote:
>>
>> Dint see any further response on this.
> Well I'm mostly puzzled as to why RedHat's grub-legacy is faster. Which
> FS is it?
>> =A0So can I assume the block-io patch
>> provided will become part of some official release ? If so, which one ?
> It will be committed after 1.99 is released. So it will be in 2.00
>> =A0Do I
>> need to log a bug for this ?
> No need.
>
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Bean

