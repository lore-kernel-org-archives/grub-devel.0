Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcTHW-00063k-EF
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 04:11:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33660)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcTHU-00061t-AN
	for grub-devel@gnu.org; Wed, 24 Aug 2016 04:11:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcTHP-00068c-4K
	for grub-devel@gnu.org; Wed, 24 Aug 2016 04:11:27 -0400
Received: from mail-lf0-f44.google.com ([209.85.215.44]:34230)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcTHO-00068S-S0
	for grub-devel@gnu.org; Wed, 24 Aug 2016 04:11:23 -0400
Received: by mail-lf0-f44.google.com with SMTP id l89so6334655lfi.1
	for <grub-devel@gnu.org>; Wed, 24 Aug 2016 01:11:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=q3tf/Q82KXaBmMi27mFCo0tPqyKLtSMWKX/xJGpR5po=;
	b=GT8+Mj04GeQiZCPtR+0bmOf32y8Omu5RBM2FseODzt86RUYZQuJx3DH1TVsVhWGCI8
	awwN/42FH3tOaOhk1S+KTYZ3j4b1DZREqhDYsP3T6Z2DaJgpoanyiuqP+24+CttS22gf
	R1kbbg2hLuOakeqp4qBPWA6c00lR//UQkNGtK1LuXVM9K2zdTkBdeB2kuEbMdlhUHTf0
	09G1QmzGVX9ciZRRibC8rq+cVn5fPrPOEn/Amw3ssiZ4E1Cy+Bu7FUyfw3QrLt7xgY3f
	2EqxQhVK8Py88oIGv54Ot10twlF9iM5mCgnDRUzuJW9pnAiv40mnFX6L6ei3CeEdKj9E
	2FWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=q3tf/Q82KXaBmMi27mFCo0tPqyKLtSMWKX/xJGpR5po=;
	b=RQK1f0Q+JA4/k5dpSS7chy+m1mzguLEUiac/RiabuGCg5RnLe0XnbTHh+wHnEw3jUA
	4jZNyFrPU5REGjp7umyVV4OZ5AGz/N1A/8yFY1YVgJEvwwZj2j4ON3N9c5tJrvF0vnup
	kw2aVLr9dMS36EwpG/HDm0APfTrTO2ZOvpgdgYdicFsy3IdPMAlmQP/8oSWWTFFJo63T
	y3pav9u9BKr2nDT5FAcxHM2vjfnM+inUSFP4fd3OAuN0xzo9ADnVyq4RRgcYgba935p5
	Fj3/zP9LqqvTPdRtsKOWU06fDtQ5ht5AwUD5dHjN3CYZ9y2GAVl2nfhOeB/dNrTTeezW
	jf4Q==
X-Gm-Message-State: AE9vXwNp/W+RttsWIzTph8x9ESz3W8D2KIHba7gwjzf9VI4EklAKDgnHJvA0mtj3BMjQuw==
X-Received: by 10.25.158.147 with SMTP id h141mr540731lfe.63.1472026221745;
	Wed, 24 Aug 2016 01:10:21 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231])
	by smtp.gmail.com with ESMTPSA id u2sm1688277lja.16.2016.08.24.01.10.19
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 24 Aug 2016 01:10:20 -0700 (PDT)
Subject: Re: safety of save_env
To: grub-devel@gnu.org
References: <CAN9vWDLM7pSmijHAFpgAZRGOVX3BdhESRnrWvx80Btt3teuOEA@mail.gmail.com>
	<d0fb3d5c-100e-08ec-10be-7697a3922702@gmail.com>
	<CAN9vWDKdAxb=1edAN0bUcu8V6VmVGf3rL1SCpGBJa2doA_8XUw@mail.gmail.com>
	<5c877f46-a894-357d-b542-fd5792946ec6@gmail.com>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-f2fs-devel@lists.sourceforge.net
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <1a4f93ac-40fd-afd9-25de-84facaf3bbe0@gmail.com>
Date: Wed, 24 Aug 2016 11:10:19 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <5c877f46-a894-357d-b542-fd5792946ec6@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.44
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 24 Aug 2016 08:11:29 -0000

24.08.2016 10:17, Andrei Borzenkov пишет:
> 24.08.2016 07:15, Michael Zimmermann пишет:
>> I mean safe in the sense that it would not destroy data outside of that
>> file (no matter if writing was successful or not) or even destroy/add
>> errors to  the filesystem.(ext*, f2fs, fat*, ...).
>>
> 
> It computes block list of file data and then overwrites these blocks. It
> will abort if file is sparse. It actually even double checks block list
> by reading directly from disk (bypassing filesystem driver) and
> comparing results.
> 
> So it looks reasonably safe in that it should not write outside of space
> already allocated for file data on disk. It obviously will not work for
> filesystem that computes checksums over data like btrfs or zfs; these
> filesystems currently ignore read hooks so always return empty block
> list (leading to confusing error message).
> 
> For journalled filesystems there is non-zero probability that journal
> replay will change content of those blocks.
> 
> Note that it depends on explicit fs driver support; looking e.g. at f2fs
> patch inline data bypasses read hook. Probably not an issue for 100M
> file though.
> 

Speaking about f2fs - does it use checksums for data or metadata? In
particular, if supporting block lists for inline data metadata checksums
may be an issue then.

Also I understand that it is designed for media which may not support
direct sector size write, or am I wrong?

Hmm ... inode checksums do mean problem for ext4 with inline data (not
yet in GRUB upstream).

>> On Tue, Aug 23, 2016 at 9:59 PM, Andrei Borzenkov <arvidjaar@gmail.com>
>> wrote:
>>
>>> 23.08.2016 21:51, Michael Zimmermann пишет:
>>>> Hi,
>>>>
>>>> how safe is the usage of save_env? I'm considering writing like 100MB to
>>> a
>>>> loop file using the technique used by this command.
>>>>
>>>
>>> Define "safe". Command is filesystem agnostic and expects fully
>>> preallocated file; it writes on block level. It also builds full content
>>> of environment file in memory before writing it out; so it may fail on
>>> systems with small amount of memory.
>>>
>>> It attempts to verify that file can be represented by block lists and it
>>> does not overwrite blocks outside of allocated for the file.
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 


