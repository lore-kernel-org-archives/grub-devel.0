Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1McQxF-0003Pj-0t
	for mharc-grub-devel@gnu.org; Sat, 15 Aug 2009 17:38:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1McQxC-0003OK-Dj
	for grub-devel@gnu.org; Sat, 15 Aug 2009 17:38:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1McQx8-0003MG-M8
	for grub-devel@gnu.org; Sat, 15 Aug 2009 17:38:22 -0400
Received: from [199.232.76.173] (port=42320 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1McQx8-0003MA-Fc
	for grub-devel@gnu.org; Sat, 15 Aug 2009 17:38:18 -0400
Received: from arnold.marlboro.edu ([206.192.68.78]:36980)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1McQx8-0003Y5-4q
	for grub-devel@gnu.org; Sat, 15 Aug 2009 17:38:18 -0400
Received: from [192.168.0.102] (71-10-231-36.dhcp.oxfr.ma.charter.com
	[71.10.231.36])
	by arnold.marlboro.edu (Postfix) with ESMTP id 64456178061;
	Sat, 15 Aug 2009 17:37:57 -0400 (EDT)
Message-ID: <4A872AB4.9050908@isaac.cedarswampstudios.org>
Date: Sat, 15 Aug 2009 17:37:56 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.22 (X11/20090608)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <d7ead6de0908150712k6c90dd16m2ea5c68a35b9ab93@mail.gmail.com>
In-Reply-To: <d7ead6de0908150712k6c90dd16m2ea5c68a35b9ab93@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Marlboro-Information: Please contact techsupport@marlboro.edu for more
	information
X-Marlboro-MailScanner-ID: 64456178061.A8B1E
X-Marlboro-MailScanner: clean
X-Marlboro-SpamCheck: not spam, SpamAssassin (not cached, score=-0.117,
	required 6, autolearn=disabled, BAYES_00 -2.60, J_CHICKENPOX_83 0.60,
	RCVD_IN_PBL 0.91, RCVD_IN_SORBS_DUL 0.88, RDNS_DYNAMIC 0.10)
X-Marlboro-MailScanner-From: ml@isaac.cedarswampstudios.org
X-Marlboro-MailScanner-Watermark: 1250977077.59265@deUfX+FRbfXFqoSgAWqijQ
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Disable debug messages in reiserfs.mod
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
X-List-Received-Date: Sat, 15 Aug 2009 21:38:22 -0000

Vladimir 'phcoder' Serbinenko wrote:
> Hello. Recently we had no bug-reports about ReiserFS and ...

Maybe it's because people aren't using grub to load things on ReiserFS? 
  I've stuck with Ext3 everywhere for awhile now and so do a lot of 
distros' defaults.

(not arguing against it, just thinking...)

-Isaac


