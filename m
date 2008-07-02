Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KE2cL-0000Je-5K
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2008 09:43:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KE2cF-0000Gg-JT
	for grub-devel@gnu.org; Wed, 02 Jul 2008 09:43:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KE2by-00008k-Sh
	for grub-devel@gnu.org; Wed, 02 Jul 2008 09:43:21 -0400
Received: from [199.232.76.173] (port=50326 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KE2by-00008S-Ii
	for grub-devel@gnu.org; Wed, 02 Jul 2008 09:43:06 -0400
Received: from rv-out-0708.google.com ([209.85.198.246]:48045)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KE2bx-0008DA-Qr
	for grub-devel@gnu.org; Wed, 02 Jul 2008 09:43:06 -0400
Received: by rv-out-0708.google.com with SMTP id k29so442208rvb.6
	for <grub-devel@gnu.org>; Wed, 02 Jul 2008 06:43:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=SNlkKFSgvGtK1W8008wxV8bNWDCT8RIrvfdoDsFqvEg=;
	b=VZXPHNxsgNb2jtuX4CtMMqtLlA23vQPKG8EbTRu8o8TTle+/YJ5ZJKUhAnrJDWycfA
	5TrSQ7MHyQXgfTI+ATYF0P4A4bEipFk5fddljFjFDuAsoPTUyt5nfzpAfhA+AZ4gMXl7
	rDQccKx3bP0qhcbSLObPCozXE5GEMCKBaTBI8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=pDl/11kyF46Z3X2GyNKcMR6mZ6TtqYsHbZz2hplWi2HBIHIRW6ieZdcRAF9+G0M00J
	Qt8yBqo6MBqXeQWivV9/gyjRTkDLsIT+QtJKD1TCS5cjosKbo8WrvC3AoVOB4gHzIOM6
	M5L/h09JudiVmeh40DTgDslgIEOGHEduW7ngE=
Received: by 10.140.157.1 with SMTP id f1mr4379938rve.220.1215006180141;
	Wed, 02 Jul 2008 06:43:00 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Wed, 2 Jul 2008 06:43:00 -0700 (PDT)
Message-ID: <ca0f59980807020643h49dd06d8yd297c5dc565b614f@mail.gmail.com>
Date: Wed, 2 Jul 2008 21:43:00 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806201004w5dbd072n7032dbb16d89cf2@mail.gmail.com>
	<ca0f59980806241011p29238a9q5ea4a05c2f2a9467@mail.gmail.com>
	<48616E3E.5010508@isaac.cedarswampstudios.org>
	<ca0f59980806242349j376650a9h29920c2aed41b92f@mail.gmail.com>
	<48623F1B.4090801@isaac.cedarswampstudios.org>
	<ca0f59980806250654g5a19ecf7r21f0f3d4441ff3b6@mail.gmail.com>
	<486617C1.3040705@isaac.cedarswampstudios.org>
	<ca0f59980806280455u3fb0afe9s40bc502339c21f89@mail.gmail.com>
	<486820D7.2030404@isaac.cedarswampstudios.org>
	<ca0f59980806292205r7e7a000bs35c014e866471d92@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New x86_64 EFI patch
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
X-List-Received-Date: Wed, 02 Jul 2008 13:43:27 -0000

Hi,

Any comment ?

As this patch is quite large, it's getting more difficult to sync with
HEAD. If there is no objection, I'd like to commit it soon.

-- 
Bean


