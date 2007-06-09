Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hwteh-0006kq-Nr
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2007 01:38:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hwtee-0006k8-Vs
	for grub-devel@gnu.org; Sat, 09 Jun 2007 01:38:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hwted-0006jb-Lx
	for grub-devel@gnu.org; Sat, 09 Jun 2007 01:38:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hwted-0006jY-ED
	for grub-devel@gnu.org; Sat, 09 Jun 2007 01:38:27 -0400
Received: from m15-112.126.com ([220.181.15.112])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <bean123@126.com>) id 1Hwtec-0005Gn-3v
	for grub-devel@gnu.org; Sat, 09 Jun 2007 01:38:27 -0400
Received: from localhost (unknown [123.49.202.250])
	by smtp2 (Coremail) with SMTP id wKjJDLC7KwTNPGpG+e+LAQ==.15284S2;
	Sat, 09 Jun 2007 13:38:22 +0800 (CST)
Date: Sat, 9 Jun 2007 13:37:47 +0800
From: Bean <bean123@126.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070609053747.GA9868@ws3.vdp.com>
References: <20070608040212.GA2257@ws3.vdp.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070608040212.GA2257@ws3.vdp.com>
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Coremail-Antispam: 1U3Yxn0WfASr-VFAUDIcSsGvfJTRUUUjekFxVCF77xC6IxKo4
	kEV4ylIxAIcVC2z280aVAFwI0_Jr0_Gr1lnxkEFVAIw20F6cxK64vIFxWlx4CE17CEb7AF
	67AKxVWUJVWUXwCjxxvEw4Wle4C267I2x7xF54xIwI1lYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4l4x8a6c8ajcxJMcIj6I8E87Iv67AKxVWUJVW8JwAFxVCaYxvI4VCIwcAKzIAtMxkI7II2
	jI8vz4vEwIxGrwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UMxkIecxEwVAFwVW8WwAFF2
	0E14v26r1j6r4UM7kC6x804xWl1IIY67AEw4v_Jr0_Jr4l5I8CrVACY4xI64kE6c02F40E
	x7xfM7k0a2IF6F4Un29KB7ZKAUJUUUUUnxnvy29KBjDU0xZFpf9x07jXhLnUUUUU129KBj
	DU=
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Variable assignment not working as expected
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
X-List-Received-Date: Sat, 09 Jun 2007 05:38:29 -0000

I try the following command:

set AA=1
set BB=$AA

then type set, it shows:

AA=1
BB=

should the value of BB be 1 ?

BTW, i notice that echo.c exists, but no echo.mod is generated.



