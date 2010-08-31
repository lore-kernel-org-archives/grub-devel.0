Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqYkE-0005wd-9C
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 17:51:54 -0400
Received: from [140.186.70.92] (port=60022 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqYjw-0004xe-6q
	for grub-devel@gnu.org; Tue, 31 Aug 2010 17:51:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OqYa1-0004qS-5g
	for grub-devel@gnu.org; Tue, 31 Aug 2010 17:41:25 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:52015)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1OqYa0-0004qJ-VH
	for grub-devel@gnu.org; Tue, 31 Aug 2010 17:41:21 -0400
Received: from acsinet15.oracle.com (acsinet15.oracle.com [141.146.126.227])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.2) with ESMTP id
	o7VLfFrh004115
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 21:41:18 GMT
Received: from acsmt354.oracle.com (acsmt354.oracle.com [141.146.40.154])
	by acsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o7VI6pUM009104
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 21:41:14 GMT
Received: from abhmt019.oracle.com by acsmt353.oracle.com
	with ESMTP id 550316711283290794; Tue, 31 Aug 2010 14:39:54 -0700
Received: from bergsoft (/129.153.3.87)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 31 Aug 2010 14:39:53 -0700
Date: Tue, 31 Aug 2010 14:38:03 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100831211952.GE21862@riva.ucam.org>
Message-ID: <alpine.GSO.2.00.1008311436110.343333@oretfbsg.ybpny>
References: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
	<4C7D674F.1060703@oracle.com>
	<20100831211952.GE21862@riva.ucam.org>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: GRUB2 and libzfs on Solaris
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
X-List-Received-Date: Tue, 31 Aug 2010 21:51:52 -0000



Quoting Colin Watson, who wrote the following on Tue, 31 Aug 2010:

> On Tue, Aug 31, 2010 at 01:34:23PM -0700, Seth Goldberg wrote:
>>  On Solaris, libzfs also requires libdlpi (from /usr/lib) and libdladm
>> (from /lib), so adding some stuff to configure to detect Solaris and add
>> the missing libraries is needed.
>
> I don't suppose we're lucky enough that there's a pkg-config file,
> rather than having to manually track all of libzfs' dependencies (which
> are presumably subject to change)?

   Unfortunately not, though you could always use ldd to check the set of 
libraries that it depends on (admittedly, that includes the transitive 
closure of its dependencies as well, but it's better than nothing ;)).

  --S

