Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FgtZD-00028z-MH
	for mharc-grub-devel@gnu.org; Thu, 18 May 2006 21:14:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FgtZC-00028M-6y
	for grub-devel@gnu.org; Thu, 18 May 2006 21:14:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FgtZ9-00027q-Ot
	for grub-devel@gnu.org; Thu, 18 May 2006 21:14:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FgtZ9-00027n-Hq
	for grub-devel@gnu.org; Thu, 18 May 2006 21:14:07 -0400
Received: from [64.233.184.225] (helo=wr-out-0506.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FgtcM-0004na-HU
	for grub-devel@gnu.org; Thu, 18 May 2006 21:17:26 -0400
Received: by wr-out-0506.google.com with SMTP id 68so792384wra
	for <grub-devel@gnu.org>; Thu, 18 May 2006 18:14:07 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=KTotLXhI9ErCFnXNzgRc5J13crB34mmOsqNdFgLRg1iKNIiKOkqC4OENuDZvvEOajROe7i7nv+cz7O+32H4rY+F1iSklRz3Gugc8BZYHP6yMBftdL0OGrBo1OPGTCN47sb20Dp2Yo+mt81nK4+93LRqqVx9ft0ZKuoZVSmw04V4=
Received: by 10.65.113.4 with SMTP id q4mr401949qbm;
	Thu, 18 May 2006 18:14:05 -0700 (PDT)
Received: by 10.65.40.5 with HTTP; Thu, 18 May 2006 18:14:05 -0700 (PDT)
Message-ID: <7ecfc990605181814t6026d81ex183cf43551ad5647@mail.gmail.com>
Date: Fri, 19 May 2006 09:14:05 +0800
From: "lee shaver" <lbgwjl@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Subject: grub-mkimage cannot be found?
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
X-List-Received-Date: Fri, 19 May 2006 01:14:10 -0000

when I run grub-install(configure with --prefix=3D/usr) on my i386-pc,
it report "/usr/sbin/grub-mkimage cannot be found". instead, this file
is installed in path "/usr/bin".
In the grub-install script:
   grub_mkimage=3D$(prefix)/sbin/grub-mkimage
but in the files /conf/i386-pc.mk and /conf/i386-pc,rmk:
     bin_UTILITY=3Dgrub-mkimage
     sbin_UTILITY=3Dgrub-setup....
in the files i386-efi.[r]mk, like this.

so, after I move grub-mkimage from bin_UTILITY to sbin_UTILITY and
rebuild it, this error disappeared.


