Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcHsL-0000W3-O1
	for mharc-grub-devel@gnu.org; Tue, 23 Aug 2016 16:00:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51751)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcHsJ-0000Vr-HE
	for grub-devel@gnu.org; Tue, 23 Aug 2016 16:00:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcHsF-0000jf-IB
	for grub-devel@gnu.org; Tue, 23 Aug 2016 16:00:43 -0400
Received: from mail-lf0-f42.google.com ([209.85.215.42]:35384)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcHsF-0000j5-2V
	for grub-devel@gnu.org; Tue, 23 Aug 2016 16:00:39 -0400
Received: by mail-lf0-f42.google.com with SMTP id f93so108626362lfi.2
	for <grub-devel@gnu.org>; Tue, 23 Aug 2016 13:00:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=CKpuMgIKPxO3ZLprz2LR5a0cahMik7i6q7zykVwk48c=;
	b=Tmn5n5ixwIcoa0xgtmjbeTEmj+0y81lZ7hzTopi5r1TnVJTx+LFRtkj8pQFpU86WJX
	beIlLqLLtx9/4O9FkDaNcRIN7JVv1KrnTWldvj6be1HNJ/5BWyKJgeVW4nQ/OsZIrfD0
	GdVSly1jtOpWYomX15+BtDDF8aOoc/Aii0j4eDPuEm84DW0XrLgGM9rfcdgYTAwNRePZ
	j+gs9BVZA/Li/Icc3QPZ36YTFvjUPDQi18Izmm8FuwOXkBiSOEfXNFf9XPzawJYchYpR
	AbAwg6IMffNk1/5hdEEfaDkwEY+qD4UK2U1gRv9uJo/GT62QHefM0RVwL4bSnZUpPJHz
	Z+DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=CKpuMgIKPxO3ZLprz2LR5a0cahMik7i6q7zykVwk48c=;
	b=Fuz9JCHVUD444AEPh0vNGEuj8M6gxu+O5jAp1fGaQ6tUP6+XxZu6Db1GywgptIhON1
	kwdSZXntlQRg0K1zR2/ap2XbuRbnbQNKZ1nEH7UzcJc+HAbJhGcG4KfnjvPkiNd8jXDF
	KrZVw/FriZjNOcjtWBFMHs2RAv+wGuEC9yIiNQ51ymtdubuflcb3FNokSXq9RbsOvV2a
	E9ZDlEGriIwGIPfc0k4bE1+g3WzJvrJBCWY4+mjLbvAZ7BXV+Fd8VS0oZismRUOFBG+B
	4l0/Z8zCgGTN7ekWV3Nog3jZiO9/66+fxDCZvFppCg40t3C5mD9StQX6Sf35RIFfzCh9
	IX1g==
X-Gm-Message-State: AEkoouv4cEBAMYAgdEb6W3yCZP2MZ3U997dmvdMziIV9KsX2V93KAjf9u+GftrfyQrDxMw==
X-Received: by 10.25.18.90 with SMTP id h87mr8847411lfi.118.1471982377863;
	Tue, 23 Aug 2016 12:59:37 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231]) by smtp.gmail.com with ESMTPSA id
	o10sm1134845lfo.47.2016.08.23.12.59.36 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 23 Aug 2016 12:59:36 -0700 (PDT)
Subject: Re: safety of save_env
To: grub-devel@gnu.org
References: <CAN9vWDLM7pSmijHAFpgAZRGOVX3BdhESRnrWvx80Btt3teuOEA@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <d0fb3d5c-100e-08ec-10be-7697a3922702@gmail.com>
Date: Tue, 23 Aug 2016 22:59:35 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <CAN9vWDLM7pSmijHAFpgAZRGOVX3BdhESRnrWvx80Btt3teuOEA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.215.42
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
X-List-Received-Date: Tue, 23 Aug 2016 20:00:44 -0000

23.08.2016 21:51, Michael Zimmermann пишет:
> Hi,
> 
> how safe is the usage of save_env? I'm considering writing like 100MB to a
> loop file using the technique used by this command.
> 

Define "safe". Command is filesystem agnostic and expects fully
preallocated file; it writes on block level. It also builds full content
of environment file in memory before writing it out; so it may fail on
systems with small amount of memory.

It attempts to verify that file can be represented by block lists and it
does not overwrite blocks outside of allocated for the file.

