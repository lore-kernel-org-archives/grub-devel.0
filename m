Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1apKCL-0006Dy-Tu
	for mharc-grub-devel@gnu.org; Sun, 10 Apr 2016 14:35:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60934)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1apKCJ-0006B1-Ub
	for grub-devel@gnu.org; Sun, 10 Apr 2016 14:35:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1apKCJ-0006Kk-29
	for grub-devel@gnu.org; Sun, 10 Apr 2016 14:34:59 -0400
Received: from mail-yw0-x236.google.com ([2607:f8b0:4002:c05::236]:34222)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ignat@cloudflare.com>) id 1apKCI-0006KY-UE
	for grub-devel@gnu.org; Sun, 10 Apr 2016 14:34:58 -0400
Received: by mail-yw0-x236.google.com with SMTP id d68so185761636ywe.1
	for <grub-devel@gnu.org>; Sun, 10 Apr 2016 11:34:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cloudflare.com; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=MIoDLRcdod8e7Res/4KwpSW9O2IIHKP1N1ghL5baFbY=;
	b=SKjfgTRhTEhwwi4jlbGVRLXJArBzSwLBQANBUWipo5HssyLTAiXZhMD1dCHdKlxAOg
	BZNfc25NvFTDncKL3M8WA6H7kjqAisPFQERu6fFE5fWxpvPFCOIMuH724KQOfAA64RTc
	E8VuokbYOqi+l+r5syvz2QuhnDqXSl0ZqB6hY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=MIoDLRcdod8e7Res/4KwpSW9O2IIHKP1N1ghL5baFbY=;
	b=lGPjXXFdWu47h/BL6RH3SGbA36t98Bssi41SZP7cOZfbn83ZNmA9MMvNGyy37vqovP
	+Myvz/ZGWWYRRTK6xXfpbdkcKhYXswt+FmOHoblW0VBxVLaM012VfN9VdO7Nj194LNTc
	hY8mxNUGwNOPsT1gHZXBdbYNlvbbix3j3xi6/6XJ+rK53SX6ysaQ/Q0y7MLkPp7uaY6n
	FsRZv0bJOcuxHXriE/yBfFioWV0A/aJH7xo+GUrLx3SHvJpD62aY0+s8zKeqe+I+Hn9X
	UCMCRKpEDgGothC/7Z00F5izD9AneT49kU5d2DM21tfclq2ygWJNgIN23ekE4VUlcQ1q
	jvuA==
X-Gm-Message-State: AD7BkJJbwnSh0OC9McNPJ8OT/SeZhuzVRbqeUawIhtEtyEZhW6Vmhg19YN2XKu8sD8BX6k4BWxar93UgUP3RPTFI
MIME-Version: 1.0
X-Received: by 10.13.212.200 with SMTP id w191mr10348701ywd.330.1460313298134; 
	Sun, 10 Apr 2016 11:34:58 -0700 (PDT)
Received: by 10.129.153.216 with HTTP; Sun, 10 Apr 2016 11:34:58 -0700 (PDT)
In-Reply-To: <570884B6.2000302@gmail.com>
References: <C91F0381-2C9A-4A8A-AEE4-4743F238D34B@cloudflare.com>
	<56FB59AD.9020804@gmail.com>
	<CALrw=nG2FmniQUb4hWG6g-O8rz_O5xsnBMYeMbV3RzTzvNooDg@mail.gmail.com>
	<CAA91j0XHd4LAd3u=OYTK8Q=aHY4UBgLbKv75G87zaNMGc7ChQg@mail.gmail.com>
	<C8482B7F-BC89-4927-A6F0-DE059B210638@cloudflare.com>
	<570884B6.2000302@gmail.com>
Date: Sun, 10 Apr 2016 19:34:58 +0100
Message-ID: <CALrw=nFvZQsjiCZiVZt=RPw8iUtuteexVLXGErayuZ_1HUUgMQ@mail.gmail.com>
Subject: Re: [PATCH] verify: search keyid in hashed signature subpackets
From: Ignat Korchagin <ignat@cloudflare.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::236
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
X-List-Received-Date: Sun, 10 Apr 2016 18:35:00 -0000

> TBH I still think that simply setting READBUF_SIZE to 64K is the simplest solution.

I would agree, but I was just a little concerned about allocating
large buffer. I'm not sure whether GRUB is considered to be able to
run on very resource constrained environments and it seemed that
per-subpacket allocation is better. But if you are sure it is OK for
64K buffer I can rewrite the code to allocate it once before using it.

> Just sign files and send new signatures and keys, I will commit them.

Will send with updated patch.

> This does more than just searching for keyid, it also hashes content, so name is misleading.

Any suggestions?

> So you allocate full subpacket length anyway. Why not set READBUF_SIZE to max size then from the very start?

See the comment about large buffer. This does per-subpacket
allocation, which should be less then overall subpacket length.

