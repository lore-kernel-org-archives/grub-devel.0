Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bcpUd-0006Yw-Nq
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2016 03:54:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60235)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcpUb-0006Yq-A8
	for grub-devel@gnu.org; Thu, 25 Aug 2016 03:54:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcpUY-00084Z-0N
	for grub-devel@gnu.org; Thu, 25 Aug 2016 03:54:29 -0400
Received: from mail-lf0-x232.google.com ([2a00:1450:4010:c07::232]:33105)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1bcpUX-00083w-Kb
	for grub-devel@gnu.org; Thu, 25 Aug 2016 03:54:25 -0400
Received: by mail-lf0-x232.google.com with SMTP id b199so28769899lfe.0
	for <grub-devel@gnu.org>; Thu, 25 Aug 2016 00:54:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=csGvbU4MWIn5jMYeP2GoeCUCvLgMjQWxwNdxUruQwdo=;
	b=bxOu6+Mregfqe/yCFOzsvZzoJcxYuyHmxk73ly8/+zGYFb4hElirzXABv/vn2SJ2S1
	By9SBtxd+/viY7rLJqiU80EZgo0m4BS2IDzFqswnxxsKyroA5dBwZ6w6C201/EQqfdLd
	CxBKI+Fm85isLAOm7CV2lDupyck4sY6LlYECOm7kqsf9p32VhF98pRYVoCBCPUY8uAY6
	ksQzsdqEjYiocxsthOQqwGkye0ghOalXg6fFmC7dWuW/xI9yPqmkzzD7C0yBA3KOQ8Kb
	gVnqn/hG1sTRkjrDFfsNPE/dmMToRVGmmANuSCj4WwxPiboj1P3F5IDMKqpV/UY1vO/B
	/3GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=csGvbU4MWIn5jMYeP2GoeCUCvLgMjQWxwNdxUruQwdo=;
	b=TgDTkozuQCIjBGkEJyTGwjfDwlrREr6xTYTS2sU56+YlB8+36JBg8wVOhZJS2jEFn7
	il5z1qDABNK3mObsIJvF2/UgeMPzDuYp1ZoIqEiMPF8UCmYVpwuBF/9LppG61SWe0aGt
	M6VJuXWLVA1+GS3SWZiZPp4mpXj6CANnmQSL/uCI5JotwxLAdZKLP1d3BvqbnVPHxXBJ
	SgTvv+X05V1y00AMjWqsYJ6Kj3WO4VD2t4+uPEjdZLocNgwxRRePXsLLIPAHA42MUeUL
	zs5HLZVd9uLbeMzKyOTXJ8a+TFJj9kZPqoVu0nEQ518B7torBjBWyyDanIhHIFsX2Wxi
	s4sQ==
X-Gm-Message-State: AEkoouupVr0/dkIipPF09fixbBNX5IyofJXdQkoy5g1HHSqMUmlqw/lTH2V+QPOpfzyHGQ==
X-Received: by 10.46.1.195 with SMTP id f64mr2034925lji.24.1472111664529;
	Thu, 25 Aug 2016 00:54:24 -0700 (PDT)
Received: from [192.168.1.44] (ppp109-252-91-231.pppoe.spdop.ru.
	[109.252.91.231]) by smtp.gmail.com with ESMTPSA id
	h68sm2741508ljh.38.2016.08.25.00.54.22
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 25 Aug 2016 00:54:23 -0700 (PDT)
Subject: Re: Fwd: A black window pop out after I select a boot entry in grub2
To: Huangwei Fang <fanghuangwei@gmail.com>, grub-devel@gnu.org
References: <9689f631-a099-9284-1929-e64dae08c5d8@oracle.com>
	<CAA91j0U37BhuJ0p2684WoDn=pTTQt5E5eY7HR1cBqVfmnijQfg@mail.gmail.com>
	<CAA0a8nUuWTYzkgrjNX-4Ai+VbVbBYb=at41B0Eq9LUxdMm7ZJg@mail.gmail.com>
	<CAKv5G8hkbkf9iTmHsP65R00zAg2uKD721YvjgqvbCbkTVBGFZg@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Enigmail-Draft-Status: N1110
Message-ID: <19dad446-826f-0ec2-b953-3df82a2e184c@gmail.com>
Date: Thu, 25 Aug 2016 10:54:22 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <CAKv5G8hkbkf9iTmHsP65R00zAg2uKD721YvjgqvbCbkTVBGFZg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::232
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
X-List-Received-Date: Thu, 25 Aug 2016 07:54:30 -0000

23.08.2016 03:44, Huangwei Fang пишет:
> Hi Andrei,
> 
> Thanks for your response for my question. I would like to ask where to find
> patch that you mentioned in your reply.

It was long ago and I'm not sure whether this was patch or simply
transparent background, but it was combination of

https://build.opensuse.org/package/view_file/openSUSE:12.2/grub2/grub2-enable-theme-for-terminal-window.patch?expand=1

https://github.com/openSUSE/branding/commit/ca2953916aa3d06fae71f86ef64ac243277c8178

You can also see why it was dropped in

https://bugzilla.opensuse.org/show_bug.cgi?id=776244

> Also, I commented out all possible
> outputs to terminal, but I still see an empty black window popping out.
> Could you give me any idea about where to do not open terminal window in
> source code?

No :) It is just as mystery to me - I could not find where terminal
window gets displayed. Any pointers are welcome.

> Thank you very much.
> 
> Thanks,
> Henry Fang
> 
> 
> ---------- Forwarded message ----------
> From: Mat Troi <mattroisang@gmail.com>
> Date: Mon, Aug 22, 2016 at 5:37 PM
> Subject: Fwd: A black window pop out after I select a boot entry in grub2
> To: Fanghuangwei@gmail.com
> 
> 
> 
> 
> ---------- Forwarded message ----------
> From: *Andrei Borzenkov* <arvidjaar@gmail.com>
> Date: Wednesday, August 10, 2016
> Subject: A black window pop out after I select a boot entry in grub2
> To: The development of GNU GRUB <grub-devel@gnu.org>
> 
> 
> On Tue, Aug 9, 2016 at 12:29 AM, Huangwei Fang <henry.fang@oracle.com>
> wrote:
>> Hi everyone,
>>
>> When I boot a system, system takes me to the grub screen to select a boot
>> entry. After I choose a boot entry, a black window pops out within the
>> colorful grub screen. In that window, it prints out the "Loading" boot
>> archive message and the progress. That black window gives the bad visual
>> part of booting a system. I was wondering how can I disable this black
>> window pop out. Does anyone know how to do it or can provide any help?
> 
> This is terminal window (same you get when entering CLI) where
> messages from commands are displayed (do not forget that menu entry is
> simply list of commands, so you *are* entering CLI in a sense). There
> is no way to disable it. Several years ago openSUSE tried to make it
> transparent, effectively hiding it; patch was dropped although I'm
> still not sure if this was some fundamental grub problem or simply
> unfortunate theme design.
> 
> If you are interested you could try it if it works for you.
> 
> While completely removing it may be technically possible (do not open
> terminal window and add dummy output that does nothing) I'm not sure
> it is good idea. You want to see errors if booting fails. Actually you
> want to see where you are stuck as well - so I'd rather add more
> output (like marking end of initrd loading).
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


