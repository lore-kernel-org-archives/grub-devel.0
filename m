Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OOCzD-0001BJ-BP
	for mharc-grub-devel@gnu.org; Mon, 14 Jun 2010 12:58:11 -0400
Received: from [140.186.70.92] (port=36488 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OOCz7-00015r-N7
	for grub-devel@gnu.org; Mon, 14 Jun 2010 12:58:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OOCyE-0007b9-VT
	for grub-devel@gnu.org; Mon, 14 Jun 2010 12:57:11 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:25701)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OOCyE-0007ab-O2
	for grub-devel@gnu.org; Mon, 14 Jun 2010 12:57:10 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o5EGv65a031789
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Mon, 14 Jun 2010 16:57:07 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o5EE6AVf009813
	for <grub-devel@gnu.org>; Mon, 14 Jun 2010 16:57:05 GMT
Received: from abhmt016.oracle.com by acsmt355.oracle.com
	with ESMTP id 344603141276534526; Mon, 14 Jun 2010 09:55:26 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 14 Jun 2010 09:55:26 -0700
Date: Mon, 14 Jun 2010 09:55:09 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100614164310.GQ21862@riva.ucam.org>
Message-ID: <alpine.GSO.2.00.1006140954100.101795@oretfbsg.ybpny>
References: <4C0BE2C7.4020407@gmail.com> <4C0D5AAE.6070504@gmail.com>
	<4C13B6A8.7060102@gmail.com> <4C13C33B.4090302@gmail.com>
	<4C15044D.9050608@gmail.com> <20100614113702.GN21862@riva.ucam.org>
	<AANLkTinXsnLZJrIZfaFPtt5JmKPwWPoi6cIw5s8do8T3@mail.gmail.com>
	<20100614132536.GO21862@riva.ucam.org>
	<20100614150251.GA19053@riva.ucam.org> <4C1651BF.9010306@gmail.com>
	<20100614164310.GQ21862@riva.ucam.org>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Auth-Type: Internal IP
X-Source-IP: rcsinet15.oracle.com [148.87.113.117]
X-CT-RefId: str=0001.0A090203.4C165F63.01B4:SCFMA4539811,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Which partitioning schemes should be supported by GRUB?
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
X-List-Received-Date: Mon, 14 Jun 2010 16:58:09 -0000


>>> === modified file 'kern/i386/pc/init.c'
>>> --- kern/i386/pc/init.c	2010-05-21 18:08:48 +0000
>>> +++ kern/i386/pc/init.c	2010-06-14 14:44:13 +0000
>>> @@ -83,6 +83,14 @@ make_install_device (void)
>>>        grub_snprintf (ptr, sizeof (dev) - (ptr - dev), ")%s", grub_prefix);
>>>        grub_strcpy (grub_prefix, dev);
>>>      }
>>> +  else if (grub_prefix[1] == ',')
>>> +    {
>>> +      /* We have a prefix, but still need to fill in the boot drive.  */
>>> +      grub_snprintf (dev, sizeof (dev),
>>> +		     "(%cd%u%s", (grub_boot_drive & 0x80) ? 'h' : 'f',
>>> +		     grub_boot_drive & 0x7f, grub_prefix + 1);
>>> +      grub_strcpy (grub_prefix, dev);
>>> +    }

   What about CD devices?  Seems like you're limiting to hd and fd here (though 
CD may just be an alias for hd198 or something like that).  Just checking :).

  --S

