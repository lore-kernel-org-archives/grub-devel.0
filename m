Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcSRz-0005kZ-2t
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2016 03:18:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50865)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcSRw-0005kM-Aj
	for grub-devel@gnu.org; Wed, 24 Aug 2016 03:18:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcSRr-0008I9-C9
	for grub-devel@gnu.org; Wed, 24 Aug 2016 03:18:12 -0400
Received: from mail-lf0-f45.google.com ([209.85.215.45]:35247)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcSRr-0008HZ-31
	for grub-devel@gnu.org; Wed, 24 Aug 2016 03:18:07 -0400
Received: by mail-lf0-f45.google.com with SMTP id f93so5472716lfi.2
	for <grub-devel@gnu.org>; Wed, 24 Aug 2016 00:18:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=qcMZ+1UYFGD0huppiCYzx7ZpI35JSr0D0HffbNG2ZM4=;
	b=Ib+xK7RrDj45RgW+J8hzKPFzEUegL9OlD3Cjfb/xBb08At2MsW+gBxClvAS+6xMTAY
	7CtrmQL6f7znqtkD/bV2Kg7kDej/qmOU18IWPOhpWlrctxsCxdj5P+Z5PJplkWHvAsLn
	PINDtKIYTN5ifBxNkPSOlLOOjon9XIxRsJdTf8AgWV39hua5Juq5uWE3KalfGacWyG3X
	Yq8uZEj/6VqBIf108Uv+1pscHxUMDpysLhdfabF+rILrhwYklJzYXyzA63tpb5d7Ea7R
	YglEcVGephB/uS/HnUZZjZY88QHKj5As9URIXPMriZ6/0Xv3NGKpvw0pG7KZy/EjCl+E
	GKDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=qcMZ+1UYFGD0huppiCYzx7ZpI35JSr0D0HffbNG2ZM4=;
	b=HPCR9XPowZBJoM9MEwExEJWURo0qAbu4Q6cSe9QJDVGivILC1lvktdEugRqww3iwzB
	mHvSZxdz1WnO1d8P4OSXMtni3RusfzLPhfs5QKBBoUCucT0O96/X5WuB/gF7OjZo7S7o
	Xdlhw2sN6wBdp0uWgmZpWZK6nfNXsz2xWT80IFZVEqmZPI7N5cH+/WxqNTwSd0a1033r
	TisOLBnNGOxLwa2VPmVpqTUJpcvR9xz7X5iZh/jmoky2vfRUzFqFo56HxBexep3/eCLd
	K1W9w7VdwWq6QeLC0ICFQzNE3/UIitnX31TztZtXaGg2RsTRSZ53Rc81C9SgQh8RchcX
	xIEA==
X-Gm-Message-State: AE9vXwPHms0jmddwXckttX+aX41SgQ4r+GRZhkKhAyH6lMd88dBYEOEvFIq6ujkWmo6sUQ==
X-Received: by 10.25.163.205 with SMTP id m196mr426055lfe.5.1472023025706;
	Wed, 24 Aug 2016 00:17:05 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231])
	by smtp.gmail.com with ESMTPSA id s2sm1696939lja.35.2016.08.24.00.17.04
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 24 Aug 2016 00:17:04 -0700 (PDT)
Subject: Re: safety of save_env
To: grub-devel@gnu.org
References: <CAN9vWDLM7pSmijHAFpgAZRGOVX3BdhESRnrWvx80Btt3teuOEA@mail.gmail.com>
	<d0fb3d5c-100e-08ec-10be-7697a3922702@gmail.com>
	<CAN9vWDKdAxb=1edAN0bUcu8V6VmVGf3rL1SCpGBJa2doA_8XUw@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <5c877f46-a894-357d-b542-fd5792946ec6@gmail.com>
Date: Wed, 24 Aug 2016 10:17:03 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <CAN9vWDKdAxb=1edAN0bUcu8V6VmVGf3rL1SCpGBJa2doA_8XUw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.45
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
X-List-Received-Date: Wed, 24 Aug 2016 07:18:13 -0000

24.08.2016 07:15, Michael Zimmermann пишет:
> I mean safe in the sense that it would not destroy data outside of that
> file (no matter if writing was successful or not) or even destroy/add
> errors to  the filesystem.(ext*, f2fs, fat*, ...).
> 

It computes block list of file data and then overwrites these blocks. It
will abort if file is sparse. It actually even double checks block list
by reading directly from disk (bypassing filesystem driver) and
comparing results.

So it looks reasonably safe in that it should not write outside of space
already allocated for file data on disk. It obviously will not work for
filesystem that computes checksums over data like btrfs or zfs; these
filesystems currently ignore read hooks so always return empty block
list (leading to confusing error message).

For journalled filesystems there is non-zero probability that journal
replay will change content of those blocks.

Note that it depends on explicit fs driver support; looking e.g. at f2fs
patch inline data bypasses read hook. Probably not an issue for 100M
file though.

> On Tue, Aug 23, 2016 at 9:59 PM, Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
> 
>> 23.08.2016 21:51, Michael Zimmermann пишет:
>>> Hi,
>>>
>>> how safe is the usage of save_env? I'm considering writing like 100MB to
>> a
>>> loop file using the technique used by this command.
>>>
>>
>> Define "safe". Command is filesystem agnostic and expects fully
>> preallocated file; it writes on block level. It also builds full content
>> of environment file in memory before writing it out; so it may fail on
>> systems with small amount of memory.
>>
>> It attempts to verify that file can be represented by block lists and it
>> does not overwrite blocks outside of allocated for the file.
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


