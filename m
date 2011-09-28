Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R91Xm-0007vQ-Fv
	for mharc-grub-devel@gnu.org; Wed, 28 Sep 2011 17:19:54 -0400
Received: from eggs.gnu.org ([140.186.70.92]:47936)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R91Xj-0007vB-K1
	for grub-devel@gnu.org; Wed, 28 Sep 2011 17:19:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R91Xh-00078A-Vg
	for grub-devel@gnu.org; Wed, 28 Sep 2011 17:19:51 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:37622)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R91Xh-000785-OU
	for grub-devel@gnu.org; Wed, 28 Sep 2011 17:19:49 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p8SLJltr032766
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 21:19:49 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p8SLJlhf021675
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 21:19:47 GMT
Received: from abhmt120.oracle.com (abhmt120.oracle.com [141.146.116.72])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p8SLJfBS001263
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 16:19:41 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 28 Sep 2011 14:19:41 -0700
Date: Wed, 28 Sep 2011 14:19:40 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-mkstandalone help text fix
In-Reply-To: <alpine.GSO.2.00.1109281415400.101470@oretfbsg>
Message-ID: <alpine.GSO.2.00.1109281419070.101470@oretfbsg>
References: <alpine.GSO.2.00.1109281415400.101470@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090204.4E838F75.004F:SCFMA922111,ss=1,re=-4.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Wed, 28 Sep 2011 21:19:52 -0000


  On second thought, that may not always be right (i.e. if there's a 
program_prefix, so "grub" would need the "transform" applied to it).

  --S

Quoting Seth Goldberg, who wrote the following on Wed, 28 Sep 2011:

> Hi,
>
>  I noticed the --help text was incorrect and incomplete, so here's a patch:
>
> --S
>
> === modified file 'util/grub-mkstandalone.in'
> --- util/grub-mkstandalone.in   2011-07-25 06:19:30 +0000
> +++ util/grub-mkstandalone.in   2011-09-28 21:13:36 +0000
> @@ -47,9 +47,10 @@
>   -h, --help              print this message and exit
>   -v, --version           print the version information and exit
>   -o, --output=FILE       save output in FILE [required]
> -  -d, --directory=DIR     use images and modules under DIR 
> [default=%s/@platform@]
> +  -d, --directory=DIR     use images and modules under DIR 
> [default=${libdir}/grub/@target_cpu@-@platform@]
>   -O, --format=FORMAT     generate an image in format
> -                          available formats: %s
> +                          available formats: $(${bindir}/grub-mkimage --help 
> | \
> +                                               grep available\ formats | cut 
> -f2 -d:)
>   -C, --compression=(xz|none|auto)  choose the compression to use
>   --modules=MODULES       pre-load specified modules MODULES
>   --grub-mkimage=FILE     use FILE as grub-mkimage
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

