Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lwa42-0006JT-Vl
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2009 06:52:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lwa40-0006IQ-GB
	for grub-devel@gnu.org; Wed, 22 Apr 2009 06:52:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lwa3v-0006Fw-R7
	for grub-devel@gnu.org; Wed, 22 Apr 2009 06:52:23 -0400
Received: from [199.232.76.173] (port=54400 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lwa3v-0006Fr-K2
	for grub-devel@gnu.org; Wed, 22 Apr 2009 06:52:19 -0400
Received: from mx20.gnu.org ([199.232.41.8]:30055)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <forumanarchy@gmail.com>)
	id 1Lwa3v-0000Yw-7N
	for grub-devel@gnu.org; Wed, 22 Apr 2009 06:52:19 -0400
Received: from wf-out-1314.google.com ([209.85.200.175])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1Lwa3t-0003of-Tx
	for grub-devel@gnu.org; Wed, 22 Apr 2009 06:52:18 -0400
Received: by wf-out-1314.google.com with SMTP id 23so2592992wfg.24
	for <grub-devel@gnu.org>; Wed, 22 Apr 2009 03:52:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=9akpfLm9KUUjHc4mBkqIssPaQlAitPEKvtVsrYTVs24=;
	b=hYGK7lv3joC2KiJIB0NoZ0DNoSMHBVLtxzYWA2LnPulq/s9MPs15cEEzmINZ9FXQjU
	oq/CLf9vEO4qzqaKB07+izUf/tNbDPzZskZNGaoGPel/1DbZUothGCzf/oIZ3QvTEF6f
	kkKVhbwK3ug2/3j3eg5z6k95ZfjCCCYxYzwNg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=jYtFkYBuMPIGhi9Qv1mOALoTBa7V0N/gLQpZ6cgD32gDEX1cfURTc8zQWHzmSkz0tT
	t98eItM0AGB1nshoD7AHAnpny4BeWXYGCMinfWc1RjpxPyGcRDZkEpK5xYC6VGQ08oKV
	Qucay15N21u2ulh0sZYmbkXQR5TUqKYjQ0oKI=
MIME-Version: 1.0
Received: by 10.142.246.19 with SMTP id t19mr1978809wfh.202.1240397535458; 
	Wed, 22 Apr 2009 03:52:15 -0700 (PDT)
In-Reply-To: <d7ead6de0904211410l4bb03b56gfc95bcced6b4d8fd@mail.gmail.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<d7ead6de0904211410l4bb03b56gfc95bcced6b4d8fd@mail.gmail.com>
Date: Wed, 22 Apr 2009 20:52:15 +1000
Message-ID: <7abf96460904220352x1d7fd307v5291a146597507d9@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-kernel: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Wed, 22 Apr 2009 10:52:24 -0000

Hi

Thanks

Great, I'll be waiting till it's committed!

WOOT

Panarchy

On Wed, Apr 22, 2009 at 7:10 AM, Vladimir Serbinenko <phcoder@gmail.com> wrote:
> Hello, here is the version with changelog, fix for freebsd_module and
> licencing corrections.
> If nobody objects I'll commit it soon
> Enjoy
>
>
> On Sun, Apr 12, 2009 at 9:19 PM, Bean <bean123ch@gmail.com> wrote:
>>
>> Hi,
>>
>> This patch allows you to load amd64 freebsd kernel directly, here is an
>> example:
>>
>> set root=(hd0,1,a)
>> freebsd /boot/kernel/kernel
>> freebsd_loadenv /boot/device.hints
>> set FreeBSD.vfs.root.mountfrom=ufs:/dev/ad0s1a
>> boot
>>
>> Test successfully on FreeBSD 7.1 amd64.
>>
>> --
>> Bean
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


