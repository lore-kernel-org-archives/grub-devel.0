Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HyT4p-000856-Rm
	for mharc-grub-devel@gnu.org; Wed, 13 Jun 2007 09:39:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HyT4n-00084R-JF
	for grub-devel@gnu.org; Wed, 13 Jun 2007 09:39:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HyT4l-00084D-N8
	for grub-devel@gnu.org; Wed, 13 Jun 2007 09:39:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HyT4l-00084A-H0
	for grub-devel@gnu.org; Wed, 13 Jun 2007 09:39:55 -0400
Received: from wr-out-0506.google.com ([64.233.184.229])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HyT4l-0006xx-65
	for grub-devel@gnu.org; Wed, 13 Jun 2007 09:39:55 -0400
Received: by wr-out-0506.google.com with SMTP id 55so149507wri
	for <grub-devel@gnu.org>; Wed, 13 Jun 2007 06:39:52 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=uotkKK9yehtffzRjjMlbSGyCrTGq/jmc+H18YDqce1QCEFTTkAdu/U+zgehWXrYvGckvcOKUkxXHvhFTtJYVssp2EnWr6KrwO4LUSexAn65+V9rXG388A4sPqfgmJ+fZ93Glcvon/0AczBeOaUFaHB+ZIZ3e9sB0p3VMVJ7+hb4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=g5uas6Owv9TCnmPKLNwjIOVTAXeZe6cfUc/zZsdTp4WEW75BOpE4DM1SgObvec/VZ0kUYgzCSpig4xhGGZmLIazmiqjfu960XBOVMp9rTSeIGBfxGLgO30wp+VNLOla402L0XV6JRblrC2u+/dgEk2lj+/F9dWzXFIdLLieDfEY=
Received: by 10.78.140.17 with SMTP id n17mr190988hud.1181741992053;
	Wed, 13 Jun 2007 06:39:52 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Wed, 13 Jun 2007 06:39:52 -0700 (PDT)
Message-ID: <8c0c43de0706130639n3192ec1ev9a6d2201836f9067@mail.gmail.com>
Date: Wed, 13 Jun 2007 09:39:52 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8c0c43de0706130533y1dbec4b6ka302af5f8960b2ea@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706130533y1dbec4b6ka302af5f8960b2ea@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: QEMU and ElTorito and EDD 3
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
X-List-Received-Date: Wed, 13 Jun 2007 13:39:58 -0000

On 13/06/07, Alex Roman <alex.roman@gmail.com> wrote:
> However, it does not support ElTorito extensions... I called the 4D
> function (Return Boot Catalog) and the QEMU BIOS (I think) printed a
> "nice" informative message:
> "FATAL: Int13 eltorito call with AX=4D00. Please report" (see screenshot)

Furthermore, I wonder... If QEMU doesn't support this, and installing
Windows and other operating systems off CDs works, will many BIOSes
support this interface at all? PHOENIX BIOSes should, IMO, since the
ElTorito standard is made by PHOENIX, but what about the others?

We might have to read the boot catalog manually, not with the 4Dh
function to achieve more compatibility. Tonight I'll try to do an
"Extended Read", function 42h, to get the boot catalog and parse it in
a structure and see if it "makes sense".

-- 
Alex Roman <alex.roman@gmail.com>


