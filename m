Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtD96-0007Ge-TA
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 01:24:32 -0400
Received: from [140.186.70.92] (port=54207 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtD91-0007GP-O6
	for grub-devel@gnu.org; Wed, 08 Sep 2010 01:24:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OtD90-0002f6-RE
	for grub-devel@gnu.org; Wed, 08 Sep 2010 01:24:27 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:55249)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OtD90-0002ez-MY
	for grub-devel@gnu.org; Wed, 08 Sep 2010 01:24:26 -0400
Received: by wwb24 with SMTP id 24so7972916wwb.30
	for <grub-devel@gnu.org>; Tue, 07 Sep 2010 22:24:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=6kni+EbL9QFWpGrzODs76FQy65YyGgQ9COn3OxEMPVw=;
	b=OVraoXzVo+kIxEGfqIH0Sl8J0+rzrj/Y2r5SkrqY3I6sNHhPHxIkg5giDbaD9Wg8I6
	cczGfl76ORUQonWo8sRj5Yqto7LLKjBCiQ/PQMZV4c3w45Pj5e0xMHRmadz42kzS5uze
	090HOpGGkpGf+1Ub8uigosGTeP3M9lILtXCQQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=GPExuG8FViumVHCICFogEi9cxe0qA+QU9OZDGJKi6n/902sSDj3/6fqp+kVD85zGoe
	MI9pegSvL8a0YipbTx6I/awnZ2DEAw0+B+SrbgjvMRJj6cs/RiXsw6PspP2yKXqFKNRr
	+kjJ1NKOzAAocdiAo6irBolG7S0AJEG5wo+IA=
MIME-Version: 1.0
Received: by 10.216.7.129 with SMTP id 1mr570695wep.90.1283923465677; Tue, 07
	Sep 2010 22:24:25 -0700 (PDT)
Received: by 10.216.8.149 with HTTP; Tue, 7 Sep 2010 22:24:25 -0700 (PDT)
In-Reply-To: <AANLkTimQiGZarAOki_GNeipJLzkxd_dF3Gqu-=3c_Ypw@mail.gmail.com>
References: <20100907234220.54cf8040@gmail.com>
	<AANLkTimQiGZarAOki_GNeipJLzkxd_dF3Gqu-=3c_Ypw@mail.gmail.com>
Date: Wed, 8 Sep 2010 14:54:25 +0930
Message-ID: <AANLkTikkOJAJftfOxj2U=UBJWuYjVri+gfLeU0v4NrxM@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LiveCD bootloader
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
X-List-Received-Date: Wed, 08 Sep 2010 05:24:31 -0000

Hi,

On Wed, Sep 8, 2010 at 2:39 PM, Brendan Trotter <btrotter@gmail.com> wrote:
> GRUB and Linux use "video mode numbers" to request a video mode. These
> video mode numbers can be different for different video cards. Early
> versions of VBE did define some standard mode numbers, but these
> became obsolete in VBE version 2.0 (back in 1994). Software written
> after 1994 shouldn't rely on these obsolete video mode numbers. For
> example, if you're lucky mode 0x118 might be 1024*768 with 24-BPP, but
> nothing guarantees that anymore, and it could easily be any other
> video mode. There's also no guarantee that the the video card supports
> the video mode (e.g. a lot of video cards only support 32-BPP video
> modes and don't support any 24-BPP video modes; and some only support
> 24-BPP video modes and not 32-BPP video modes; and the same is true
> for 15-BPP vs. 16-BPP).

My apologies.

It seems GRUB2 has improved a lot, and doesn't rely on the obsolete
"standard video mode numbers" anymore. Except for problems caused by
video modes that are supported by the video card but not supported by
the monitor; it's mostly only a problem with Linux itself now.


Cheers,

Brendan

