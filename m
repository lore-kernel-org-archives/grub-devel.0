Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZdLk-0007Mi-Ed
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 23:48:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZdLj-0007M4-3F
	for grub-devel@gnu.org; Mon, 25 Jan 2010 23:48:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZdLh-0007LH-GW
	for grub-devel@gnu.org; Mon, 25 Jan 2010 23:48:22 -0500
Received: from [199.232.76.173] (port=34901 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZdLh-0007L8-Bx
	for grub-devel@gnu.org; Mon, 25 Jan 2010 23:48:21 -0500
Received: from qw-out-1920.google.com ([74.125.92.147]:49366)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NZdLh-0005PG-1m
	for grub-devel@gnu.org; Mon, 25 Jan 2010 23:48:21 -0500
Received: by qw-out-1920.google.com with SMTP id 5so144573qwc.24
	for <grub-devel@gnu.org>; Mon, 25 Jan 2010 20:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=vqPGu4bWKvo/FAzAT9QZUGqEAw98bFcuJZLEF7ZmSRY=;
	b=XiDLHSgV8GomeJ+aEub8lvxbSYipR6diz8r2E1NIuqq1suVwZ8IV46GzOH4dPIfe3W
	ikRjG8EOlqgcxEDcKCFdD4i0lF+jI5n8mV8bXh/KFMFsqLM0NsjX5l4Iej1mrFBPr9A9
	9sOdpDSK7e/SGMni2LFQ/IvoBnFKvQBt3jQLs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=B2q25kBre6NuigvyzWtIk6NlzoB/GnCHZcdLTOkR5+qdS1PE3fqRxpJ2MiSMMVgKRj
	Q5P3hMNVn8Jl3hSmBDCDv9CIPhNVlYDvBRQnBKjIWs1jr3EyaQ+LhAVxaeCAOn3xQsow
	qU/wmoGJRO+r1FUryXuQ32hXMrunWREIl6hg4=
MIME-Version: 1.0
Received: by 10.220.124.87 with SMTP id t23mr1103780vcr.44.1264481300431; Mon, 
	25 Jan 2010 20:48:20 -0800 (PST)
In-Reply-To: <d019d53c1001232042kb81913fk50ffe1017dcc8487@mail.gmail.com>
References: <d019d53c1001232042kb81913fk50ffe1017dcc8487@mail.gmail.com>
Date: Tue, 26 Jan 2010 10:18:20 +0530
Message-ID: <d019d53c1001252048xd9a027aq1fe2224e9325db98@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] [RESEND] For loop support to GRUB script
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 26 Jan 2010 04:48:23 -0000

Pushed into branches/for-loop



-- 
bvk.chaitanya


