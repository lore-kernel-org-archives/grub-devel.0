Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DHGZN-0006BG-Dx
	for mharc-grub-devel@gnu.org; Fri, 01 Apr 2005 02:27:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DHGZE-00067y-91
	for grub-devel@gnu.org; Fri, 01 Apr 2005 02:27:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DHGZ5-00065x-4J
	for grub-devel@gnu.org; Fri, 01 Apr 2005 02:27:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DHGZ3-0005zz-OM
	for grub-devel@gnu.org; Fri, 01 Apr 2005 02:27:33 -0500
Received: from [64.233.170.206] (helo=rproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DHGCN-0002V3-Qd
	for grub-devel@gnu.org; Fri, 01 Apr 2005 02:04:07 -0500
Received: by rproxy.gmail.com with SMTP id c16so707080rne
	for <grub-devel@gnu.org>; Thu, 31 Mar 2005 23:04:07 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:user-agent:x-accept-language:mime-version:to:subject:content-type:content-transfer-encoding;
	b=K4rTEGDuRxSmwx2ByUOK2+/WYgauz9maA4bfVni4Y9+Z7YCv3Hi/ufc8eV148goJ5H5fUjTKw39nVtoN9AgPFuSUCosJKPSCdp7Ljqr3EDs8NeBae4x7KbU2HZmeJsFnAaXxDpI5C2wvReN4YLe6ODhCrtbOp9dOeyrnBVjbb0I=
Received: by 10.39.1.30 with SMTP id d30mr1586617rni;
	Thu, 31 Mar 2005 23:04:06 -0800 (PST)
Received: from ?218.9.121.249? ([218.9.121.249])
	by mx.gmail.com with ESMTP id h18sm494649rnb.2005.03.31.23.04.04;
	Thu, 31 Mar 2005 23:04:06 -0800 (PST)
Message-ID: <424CF241.3030306@gmail.com>
Date: Fri, 01 Apr 2005 15:03:29 +0800
From: Hanzac Chen <hanzac@gmail.com>
User-Agent: Mozilla Thunderbird 1.0 (Windows/20041206)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Subject: Test GRUB2 compiled by MingW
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
X-List-Received-Date: Fri, 01 Apr 2005 07:27:47 -0000

Hi,

After I get the GRUB2 successfully compiled by MingW (since it now can
handle binary output with its latest version of binutils), I can't boot
it after making the image according to the README.

1. boot it with QEMU, got "GRUB loading kernel..." then it seemed to be
dead.
2. boot it with Bochs, got a little bit further and displayed "no upper
memory".

BTW: When generate the kernel_syms.lst, every symbol should have a
underline at the beginning when compiling with some kind of compiler
like MingW.

Bye,
Hanzac



