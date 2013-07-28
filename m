Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V3VI0-0002Ye-AX
	for mharc-grub-devel@gnu.org; Sun, 28 Jul 2013 14:01:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34787)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V3VHq-0002Xp-Ca
	for grub-devel@gnu.org; Sun, 28 Jul 2013 14:01:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V3VHg-0000l5-3Q
	for grub-devel@gnu.org; Sun, 28 Jul 2013 14:01:42 -0400
Received: from mail-ee0-x235.google.com ([2a00:1450:4013:c00::235]:34748)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1V3VHf-0000km-TM
	for grub-devel@gnu.org; Sun, 28 Jul 2013 14:01:32 -0400
Received: by mail-ee0-f53.google.com with SMTP id b15so300787eek.26
	for <grub-devel@gnu.org>; Sun, 28 Jul 2013 11:01:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=cP0x7CYYyTFBKDx3x7JMV7zqaMZWYSc7MjL3jftjoFU=;
	b=xZVhNd61jld0RWhBySrKU9KsrwqCl88S+tf1jnl9syVjvg9/XeY9PynFYKV9dgboiS
	HZdAjxgcEMUcoHLULu8b7z5b4csoLXBaiQO+tNC3EmSQG4AFE6P7I+JPR1lZyPqYqCFA
	+xB86nJQL0G2UD6pckD18YCwzkOJahoI7IxFxTI8snP7fwMYGqP2YfjLncqt6GCaBrmu
	LvIVfXNT7Dktwd5cO8sJ2NivlaQWDaIs179Y25se/dWRk+a3+xY8gXcW5UrT/RU6eGxy
	SprWPHv/E15vH/HhFQrNQ5Eh5pZw9Uffz/Bylsvmf7k5YUFFZnWq2QtoawlPOyvzw/BW
	hdhQ==
X-Received: by 10.15.74.199 with SMTP id j47mr4115504eey.154.1375034490409;
	Sun, 28 Jul 2013 11:01:30 -0700 (PDT)
Received: from [192.168.1.113] (31-249.1-85.cust.bluewin.ch. [85.1.249.31])
	by mx.google.com with ESMTPSA id r54sm96403735eev.8.2013.07.28.11.01.29
	for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sun, 28 Jul 2013 11:01:29 -0700 (PDT)
Message-ID: <51F55C79.3080405@gmail.com>
Date: Sun, 28 Jul 2013 20:01:29 +0200
From: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:17.0) Gecko/20130630 Icedove/17.0.7
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] [ARM] Enable boot module for arm
References: <51EBE025.6040302@gmail.com> <51F137FE.4030102@gmail.com>
	<51F139FF.2030402@gmail.com> <51F13E82.7040207@gmail.com>
	<20130727074625.64ad89d2@opensuse.site>
	<51F34AE4.1080709@gmail.com>
	<20130727091936.20e9a978@opensuse.site>
	<51F3DCD7.7090407@gmail.com>
	<20130728205141.0621c44c@opensuse.site>
In-Reply-To: <20130728205141.0621c44c@opensuse.site>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4013:c00::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 28 Jul 2013 18:01:50 -0000

On 28.07.2013 18:51, Andrey Borzenkov wrote:
>     Load Address: 08000000
>     Entry Point:  08000000
This obviously can't work if this address is unavailable. You need to 
change linking address.

