Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HyoNS-0003t8-J6
	for mharc-grub-devel@gnu.org; Thu, 14 Jun 2007 08:24:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HyoNQ-0003rF-C5
	for grub-devel@gnu.org; Thu, 14 Jun 2007 08:24:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HyoNO-0003p6-Rl
	for grub-devel@gnu.org; Thu, 14 Jun 2007 08:24:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HyoNO-0003oz-LM
	for grub-devel@gnu.org; Thu, 14 Jun 2007 08:24:34 -0400
Received: from ug-out-1314.google.com ([66.249.92.172])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1HyoNO-0007uF-8P
	for grub-devel@gnu.org; Thu, 14 Jun 2007 08:24:34 -0400
Received: by ug-out-1314.google.com with SMTP id 34so715175ugf
	for <grub-devel@gnu.org>; Thu, 14 Jun 2007 05:24:33 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=CjUYGMZeLP5bafScKxIUr6LvYGMH1cmoMa/VO3VMLfk87gmZRqsRc75k58hu4+vKCPJZWGK6gZjfY3PlRrHde/FqAd1eNs/UJRm9fG1mwVcIgKJJAWPXALVw+0yjVVyOFI3p40ytd2k26i452Gci/EfATZ8oA8yjpKrcGl2xkpc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=gvk0P9f9x+a4hI62VRxQPvoK7yQIkTjepnKazGa7/qEbkm9/FFcmXnGqVQgGjKMitl+xe0v2JXoXM3EjcMUtSfKHmtzv7UVT1MQX5/0g0ljTP8QoRZAc2bz9S0cftcXEFsf4AkvmHT43tGxFT0hbLCDVEPmGHs5oIgJNswYfID4=
Received: by 10.78.180.16 with SMTP id c16mr638115huf.1181823873161;
	Thu, 14 Jun 2007 05:24:33 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Thu, 14 Jun 2007 05:24:32 -0700 (PDT)
Message-ID: <8c0c43de0706140524h62e98fc4g1b053c3d26a27a16@mail.gmail.com>
Date: Thu, 14 Jun 2007 08:24:32 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8c0c43de0706130639n3192ec1ev9a6d2201836f9067@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0706130533y1dbec4b6ka302af5f8960b2ea@mail.gmail.com>
	<8c0c43de0706130639n3192ec1ev9a6d2201836f9067@mail.gmail.com>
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
X-List-Received-Date: Thu, 14 Jun 2007 12:24:36 -0000

On 13/06/07, Alex Roman <alex.roman@gmail.com> wrote:
> We might have to read the boot catalog manually, not with the 4Dh
> function to achieve more compatibility. Tonight I'll try to do an
> "Extended Read", function 42h, to get the boot catalog and parse it in
> a structure and see if it "makes sense".

I tried the extended read as follows:
  struct grub_biosdisk_dap dap;
  grub_uint8_t buffer[2048];
  dap.length = sizeof( dap );
  dap.reserved = 0;
  dap.blocks = 1;
  dap.buffer = (grub_uint32_t) buffer;
  dap.block = 17;
  x = grub_biosdisk_rw_int13_extensions( 0x42, drive, &dap );

"drive" was still 0xe0.

However, all I get in buffer is 0's. I tried reading other blocks as
well (e.g. 0, 1...). Any idea if I'm doing something wrong?

Thanks!

-- 
Alex Roman <alex.roman@gmail.com>


