Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JDxQJ-0003MI-MH
	for mharc-grub-devel@gnu.org; Sun, 13 Jan 2008 02:38:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JDxQI-0003Jm-Cr
	for grub-devel@gnu.org; Sun, 13 Jan 2008 02:38:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JDxQG-0003Fb-JG
	for grub-devel@gnu.org; Sun, 13 Jan 2008 02:38:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JDxQG-0003FD-Bg
	for grub-devel@gnu.org; Sun, 13 Jan 2008 02:38:24 -0500
Received: from py-out-1112.google.com ([64.233.166.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JDxQG-0006ks-R6
	for grub-devel@gnu.org; Sun, 13 Jan 2008 02:38:24 -0500
Received: by py-out-1112.google.com with SMTP id u52so1828271pyb.1
	for <grub-devel@gnu.org>; Sat, 12 Jan 2008 23:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=nO+KgrZwBcij51cIKyZ8SRbVNN7A5Hu+hvYJL8qRSuM=;
	b=vrWCJ9L2fm2JxQl4ksHpJ8Pan2mGsh589yPTPQMr4sBx3FEBQlTsckd31G0WDL13CuS0pye4WaG8Fr+jGjuypFJvY/MWu2pnOAmM2IJOzbCux80pevLOM1/W3crPNYmx6PrcIALX6k5JCDopmcaf7RUidLw44PsgnE/WV2qB+U0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=OuwY5i3x/+UkDM4TG2Jjwd1+FIreHLoCVEtZwSEe1f9O4EHZYy12GDSBygezSHNlGR7MHWv0QZczKD38qFu9I+qtza/njOZK0dnW3rQrCHMENZzF2bjPyH0n6r65Qw14spliFkY8Vbqj8UKdMuLF/LC0llN0rHzZ9kvyKBSJc+M=
Received: by 10.35.135.20 with SMTP id m20mr6061063pyn.28.1200209902419;
	Sat, 12 Jan 2008 23:38:22 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Sat, 12 Jan 2008 23:38:22 -0800 (PST)
Message-ID: <ca0f59980801122338g72b4bdb3re61d791ea88cf2ae@mail.gmail.com>
Date: Sun, 13 Jan 2008 15:38:22 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980801050304n1e40425dg1a496cdf0599b7a6@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980708030906i186b920ch260f55fb14a4c31a@mail.gmail.com>
	<200801050229.08699.okuji@enbug.org>
	<ca0f59980801042230h1afb58e8hbe467b15658432ef@mail.gmail.com>
	<200801051139.48591.okuji@enbug.org>
	<ca0f59980801050304n1e40425dg1a496cdf0599b7a6@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Transparent decompression with file system filter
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
X-List-Received-Date: Sun, 13 Jan 2008 07:38:26 -0000

Hi,

any suggestion about this patch ? i would like to commit it soon.

-- 
Bean


