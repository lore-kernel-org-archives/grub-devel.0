Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OQtDB-00028k-Cy
	for mharc-grub-devel@gnu.org; Mon, 21 Jun 2010 22:27:41 -0400
Received: from [140.186.70.92] (port=50024 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OQtD7-000287-5B
	for grub-devel@gnu.org; Mon, 21 Jun 2010 22:27:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OQtD5-00087e-Gi
	for grub-devel@gnu.org; Mon, 21 Jun 2010 22:27:37 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:53906)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OQtD5-00087Z-Bm
	for grub-devel@gnu.org; Mon, 21 Jun 2010 22:27:35 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o5M2RW9Z028080
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 22 Jun 2010 02:27:34 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o5M1N8Iu026860
	for <grub-devel@gnu.org>; Tue, 22 Jun 2010 02:27:32 GMT
Received: from abhmt003.oracle.com by acsmt355.oracle.com
	with ESMTP id 362120281277173586; Mon, 21 Jun 2010 19:26:26 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 21 Jun 2010 19:26:26 -0700
Date: Mon, 21 Jun 2010 19:26:03 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <alpine.GSO.2.00.1006211921040.318951@oretfbsg.ybpny>
Message-ID: <alpine.GSO.2.00.1006211925470.318951@oretfbsg.ybpny>
References: <alpine.GSO.2.00.1006211921040.318951@oretfbsg.ybpny>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Auth-Type: Internal IP
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-CT-RefId: str=0001.0A090206.4C201F96.011A:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Bug in multiboot_mbi2.c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Jun 2010 02:27:38 -0000


  BTW, while we're at it, we can remove the redundant 
tag->common.framebuffer_type assignment :).

  --S

Quoting Seth Goldberg, who wrote the following on Mon, 21 Jun 2010:

>
>  The code that constructs the framebuffer info has a nasty bug where the 
> field position and mask size for red are set to the GREEN values:
>
>      tag->common.framebuffer_type = MULTIBOOT_FRAMEBUFFER_TYPE_RGB;
>      tag->common.framebuffer_type = MULTIBOOT_FRAMEBUFFER_TYPE_RGB;
> -->   tag->framebuffer_red_field_position = mode_info.green_field_pos;
> -->   tag->framebuffer_red_mask_size = mode_info.green_mask_size;
>      tag->framebuffer_green_field_position = mode_info.green_field_pos;
>      tag->framebuffer_green_mask_size = mode_info.green_mask_size;
>      tag->framebuffer_blue_field_position = mode_info.blue_field_pos;
>      tag->framebuffer_blue_mask_size = mode_info.blue_mask_size;
>
>
> --S
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

