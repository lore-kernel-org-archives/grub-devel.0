Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jGku8-0003xD-VC
	for mharc-grub-devel@gnu.org; Tue, 24 Mar 2020 10:51:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33284)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jGku6-0003x4-4r
 for grub-devel@gnu.org; Tue, 24 Mar 2020 10:51:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jGku5-0002Co-4b
 for grub-devel@gnu.org; Tue, 24 Mar 2020 10:51:41 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:56105 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jGku4-0002B0-US
 for grub-devel@gnu.org; Tue, 24 Mar 2020 10:51:41 -0400
Received: from [192.168.178.35] (unknown [88.130.155.83])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 9B7F220646DE4;
 Tue, 24 Mar 2020 15:51:37 +0100 (CET)
Subject: Re: grub/head build with pre-release GCC10 ; fail @
 "grub-core/disk/mdraid1x_linux.c:181:15: error: ..."
To: pgnet.dev@gmail.com
References: <8eb2f510-0ec6-bb91-4833-1ecce54d7701@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <cab14b20-17bb-fbb0-1cd7-aef9c101155f@molgen.mpg.de>
Date: Tue, 24 Mar 2020 15:51:37 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <8eb2f510-0ec6-bb91-4833-1ecce54d7701@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Mar 2020 14:51:43 -0000

Dear PGNet Dev,


Already reported and analyzed [1]. It=E2=80=99d be nice, if you could ver=
ify=20
Thomas=E2=80=99 analysis.


Kind regards,

Paul


[1]: https://lists.gnu.org/archive/html/grub-devel/2020-03/msg00206.html

