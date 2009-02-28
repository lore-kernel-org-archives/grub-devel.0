Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LdWFB-0001r4-4q
	for mharc-grub-devel@gnu.org; Sat, 28 Feb 2009 15:57:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LdWF9-0001pv-5F
	for grub-devel@gnu.org; Sat, 28 Feb 2009 15:57:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LdWF7-0001oX-GE
	for grub-devel@gnu.org; Sat, 28 Feb 2009 15:57:06 -0500
Received: from [199.232.76.173] (port=56039 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LdWF7-0001oO-CA
	for grub-devel@gnu.org; Sat, 28 Feb 2009 15:57:05 -0500
Received: from mailout08.t-online.de ([194.25.134.20]:52260)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1LdWF6-0007YC-Vm
	for grub-devel@gnu.org; Sat, 28 Feb 2009 15:57:05 -0500
Received: from fwd07.aul.t-online.de by mailout08.sul.t-online.de with smtp 
	id 1LdWF3-0002Rw-03; Sat, 28 Feb 2009 21:57:01 +0100
Received: from [10.3.2.2]
	(ZkgrO-ZZZhPN1aaoa0apBaEtpoNn9y4+UcxvxcW3fSNzbTCNsqpkCm42TlL48c6wbw@[217.235.210.202])
	by fwd07.aul.t-online.de
	with esmtp id 1LdWEv-25XgUC0; Sat, 28 Feb 2009 21:56:53 +0100
Message-ID: <49A9A516.4010307@t-online.de>
Date: Sat, 28 Feb 2009 21:56:54 +0100
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.16) Gecko/20080702 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1234723778.4746.7.camel@fz.local> <20090221232530.GA3980@thorin>
	<49A9A3E5.8050804@t-online.de>
In-Reply-To: <49A9A3E5.8050804@t-online.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: ZkgrO-ZZZhPN1aaoa0apBaEtpoNn9y4+UcxvxcW3fSNzbTCNsqpkCm42TlL48c6wbw
X-TOI-MSGID: 6529fc6e-39cc-4b9c-a57a-6744373fdf12
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] implement grub_millisleep in util/misc.c for grub-emu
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
X-List-Received-Date: Sat, 28 Feb 2009 20:57:07 -0000

Christian Franke wrote:
> There is no warning, because none of the headers define _POSIX_C_SOURCE.

This should read: There is a warning, because features.h defines 
_POSIX_C_SOURCE :-)

-- 
Christian Franke



