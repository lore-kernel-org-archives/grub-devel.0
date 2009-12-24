Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNvzl-00078S-Lb
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2009 17:17:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNvzj-00078I-QM
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:17:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNvze-00075t-LY
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:17:19 -0500
Received: from [199.232.76.173] (port=60783 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNvze-00075q-GN
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:17:14 -0500
Received: from sca-es-mail-1.sun.com ([192.18.43.132]:39492)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NNvzG-0006d3-Gy
	for grub-devel@gnu.org; Thu, 24 Dec 2009 17:17:14 -0500
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-1.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nBOMFBX0006634
	for <grub-devel@gnu.org>; Thu, 24 Dec 2009 14:15:11 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_Gz7tuO4ELhtXj+3PUUVEZw)"
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KV600900GGIXD00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Thu,
	24 Dec 2009 14:15:11 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KV600JG1GHAARA0@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Thu, 24 Dec 2009 14:15:10 -0800 (PST)
Date: Thu, 24 Dec 2009 14:14:57 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <20091224214508.GO12122@thorin>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0912241414530.12423@oretfbsg.Jrfg.Fha.PBZ>
References: <4B2E7A49.5070901@gmail.com> <20091224214508.GO12122@thorin>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [PATCH] Add support for (pxe[:server_ip[:gateway_ip]])
 and	export pxe parameteres into grub environment
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Dec 2009 22:17:20 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_Gz7tuO4ELhtXj+3PUUVEZw)
Content-type: TEXT/PLAIN; format=flowed; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-1.sun.com id nBOMFBX0006634


  +1 :).

  --S

Quoting Robert Millan, who wrote the following on Thu, 24 Dec 2009:

>
> Hi,
>
> On Sun, Dec 20, 2009 at 08:26:01PM +0100, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
>> --- ChangeLog.pxeenv	1970-01-01 00:00:00 +0000
>> +++ ChangeLog.pxeenv	2009-12-20 19:23:11 +0000
>> @@ -0,0 +1,36 @@
>> +2009-12-19  Vladimir Serbinenko  <phcoder@gmail.com>
>> +
>> +	Support for (pxe[:server[:gateway]]) syntax and
>> +	use environment variable for PXE.
>> +
>> +	* commands/i386/pc/pxecmd.c (options): Removed.
>> +	(print_ip): Removed.
>> +	(grub_cmd_pxe): Removed
>> +	(grub_cmd_pxe_unload): New function.
>> +	* fs/i386/pc/pxe.c (grub_pxe_disk_data): New structure.
>> +	(grub_pxe_your_ip): Made static.
>> +	(grub_pxe_default_server_ip): Likewise.
>> +	(grub_pxe_default_gateway_ip): Likewise.
>> +	(grub_pxe_blksize): Likewise.
>> +	(parse_ip): New function.
>> +	(grub_pxe_open): Support server and gateway specification.
>> +	(grub_pxe_close): Free disk->data.
>> +	(grub_pxefs_open): Use disk->data.
>> +	(grub_pxefs_read): Likewise.
>> +	(grub_env_write_readonly): New function.
>> +	(set_mac_env): Likewise.
>> +	(set_env_limn_ro): Likewise.
>> +	(parse_dhcp_vendor): Likewise.
>> +	(grub_pxe_detect): Set the environment variables.
>> +	(set_ip_env): New function.
>> +	(write_ip_env): Likewise.
>> +	(grub_env_write_pxe_default_server): Likewise.
>> +	(grub_env_write_pxe_default_gateway): Likewise.
>> +	(grub_env_write_pxe_blocksize): Likewise.
>> +	(GRUB_MOD_INIT(pxe)): Set environment variables.
>> +	* include/grub/i386/pc/pxe.h (grub_pxe_mac_addr): Rename to ...
>> +	(grub_pxe_mac_addr_t): ... this. All users updated.
>> +	(grub_pxe_your_ip): Removed.
>> +	(grub_pxe_server_ip): Likewise.
>> +	(grub_pxe_gateway_ip): Likewise.
>> +	(grub_pxe_blksize): Likewise.
>
> This can go directly to trunk, if you consider it suitable.
>
> --=20
> Robert Millan
>
>  "Be the change you want to see in the world" -- Gandhi
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--Boundary_(ID_Gz7tuO4ELhtXj+3PUUVEZw)--


