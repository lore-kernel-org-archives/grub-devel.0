Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfMT-0001BK-7U
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:12:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfMQ-00018Q-Sz
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:12:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfMM-00011b-5x
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:12:10 -0400
Received: from [199.232.76.173] (port=33790 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfML-00010a-MM
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:12:05 -0400
Received: from mx20.gnu.org ([199.232.41.8]:45450)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MTfML-0002Cu-4l
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:12:05 -0400
Received: from mail-fx0-f208.google.com ([209.85.220.208])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTfMJ-0005az-Ss
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:12:04 -0400
Received: by fxm4 with SMTP id 4so364512fxm.42
	for <grub-devel@gnu.org>; Wed, 22 Jul 2009 10:12:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=rMzztBhLbgfqihEIiajRQy60H1I0rzQeFoH/jZl6py8=;
	b=DALWPFbvHE+26pau13CbC9s7Dm9nT2G5271bcNm4/bL1Yxh+gbu7kQohL35JVshFNi
	zN2c1rGqvHy1lVrfBfmeDV5pFSaS0RGinuhIuYMi9P2XSqe8yWECXF7F+GtZfkYYjeQX
	J32W9QcOwA0J9WWG4GYvb/8fivhmMrpSoFiXw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=rz7AB/jEu7j3vMfHVZ0KZlXlMFZ/Mv05vVhvoCoWbm5FJpcjvjbB52tWbwIJO7Zy1z
	62sVxJX0yJNajfeDpqdtpV4JamUq5JfyAPGW5zG3/4n7COf4lcqQmT/t3wJkoBW+fUcq
	TEjxFhsnemIytgPRUu8+53r/ABbWV0qnDpG7w=
MIME-Version: 1.0
Received: by 10.204.112.205 with SMTP id x13mr1044677bkp.170.1248282721919; 
	Wed, 22 Jul 2009 10:12:01 -0700 (PDT)
In-Reply-To: <1248282253.3517.28.camel@fz.local>
References: <4A674145.9040200@redhat.com> <1248282253.3517.28.camel@fz.local>
Date: Wed, 22 Jul 2009 19:12:01 +0200
Message-ID: <d7ead6de0907221012h6909ba16u6fa301da142028fe@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: linux-btrfs@vger.kernel.org
Subject: Re: grub-0.97/btrfs: the files fsys_btrfs.c, btrfs.h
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
X-List-Received-Date: Wed, 22 Jul 2009 17:12:11 -0000

On Wed, Jul 22, 2009 at 7:04 PM, Felix Zielcke<fzielcke@z-51.de> wrote:
> Am Mittwoch, den 22.07.2009, 18:41 +0200 schrieb Edward Shishkin:
>
> Hi Edward,
>
>> (CC linux-btrfs mailing list)
>
> Uhm there is no CC?
> I'm unsure now if I should CC it or not.
Edward had a problem sending to our list because grub-devel is
subscriber-only list. Let's CC linux-btrfs
>
> Anyway, nice to see that you work on btrfs for grub.
> But grub-legacy is totally dead now, it would be better if you would put
> your efforts into grub2.
I would be happy to assist with this. I already have such experience
porting zfs from grub-solaris to grub2
>
> --
> Felix Zielcke
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


