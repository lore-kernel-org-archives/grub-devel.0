Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O9iX7-0007g3-8B
	for mharc-grub-devel@gnu.org; Wed, 05 May 2010 13:37:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O9iX5-0007e1-6w
	for grub-devel@gnu.org; Wed, 05 May 2010 13:37:15 -0400
Received: from [140.186.70.92] (port=45109 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O9iX2-0007bC-UQ
	for grub-devel@gnu.org; Wed, 05 May 2010 13:37:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@Oracle.COM>) id 1O9iX1-0002N4-KL
	for grub-devel@gnu.org; Wed, 05 May 2010 13:37:12 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:27979)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@Oracle.COM>) id 1O9iX1-0002MT-ES
	for grub-devel@gnu.org; Wed, 05 May 2010 13:37:11 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o45Hb7PT001525
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 5 May 2010 17:37:09 GMT
Received: from acsmt355.oracle.com (acsmt355.oracle.com [141.146.40.155])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o45HNGlq004556 for <grub-devel@gnu.org>; Wed, 5 May 2010 17:37:07 GMT
Received: from abhmt005.oracle.com by acsmt355.oracle.com
	with ESMTP id 239773111273081025; Wed, 05 May 2010 10:37:05 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 05 May 2010 10:37:05 -0700
Date: Wed, 5 May 2010 10:36:43 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@Oracle.COM>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <p2gd019d53c1005050158qe8e19b40xf96805ab877b4d12@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1005051014300.101373@oretfbsg.ybpny>
References: <p2gd019d53c1005050158qe8e19b40xf96805ab877b4d12@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Auth-Type: Internal IP
X-Source-IP: acsinet15.oracle.com [141.146.126.227]
X-CT-RefId: str=0001.0A090206.4BE1ACC5.00D1:SCFMA922111,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Function parameters support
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
X-List-Received-Date: Wed, 05 May 2010 17:37:15 -0000

Hi!

Quoting BVK Chaitanya, who wrote the following on Wed, 5 May 2010:

> Hi,
>
>
> Attached patch adds function parameters ($1, $2, etc. and $#) support
> to GRUB script..  Shell expansion for "$@" and $@ specials is not yet
> available.

   This is a *great* start, but can you please add support for $* as well as a 
shift operator (though shift is not as useful when there are no looping 
constructs) so I can do something like this:

function old_multiboot {
   multiboot $1 $*
   # or
   kern=$1
   shift
   multiboot $kern $kern $*
}

  (This duplicates the first argument, important for booting multiboot kernels 
that need to see the name of the multiboot kernel file).

    Also: Do you think there's value in supporting $0, where that 
expands to the function name?

  Thanks!
  --S


