Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKgAu-0008A4-62
	for mharc-grub-devel@gnu.org; Sun, 20 Jul 2008 17:10:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKgAr-00089g-VL
	for grub-devel@gnu.org; Sun, 20 Jul 2008 17:10:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKgAq-000898-Tn
	for grub-devel@gnu.org; Sun, 20 Jul 2008 17:10:33 -0400
Received: from [199.232.76.173] (port=40459 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKgAq-000892-Lv
	for grub-devel@gnu.org; Sun, 20 Jul 2008 17:10:32 -0400
Received: from mailout05.t-online.de ([194.25.134.82]:57824)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1KKgAq-0003ek-Ma
	for grub-devel@gnu.org; Sun, 20 Jul 2008 17:10:32 -0400
Received: from fwd32.aul.t-online.de by mailout05.sul.t-online.de with smtp 
	id 1KKgAp-0001qV-00; Sun, 20 Jul 2008 23:10:31 +0200
Received: from [10.3.2.2]
	(Gvh3R4ZGohZdzj8DmYADTbEWIs1EeccXVE-FXbdmI5bzDdKctLfpzfjcHMsXZtdgSs@[217.235.253.196])
	by fwd32.aul.t-online.de
	with esmtp id 1KKgAl-0XwzNw0; Sun, 20 Jul 2008 23:10:27 +0200
Message-ID: <4883A9C4.8070204@t-online.de>
Date: Sun, 20 Jul 2008 23:10:28 +0200
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.11) Gecko/20071128 SeaMonkey/1.1.7
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1216040584.9995.52.camel@dv> <487B84FC.7050700@t-online.de>
	<1216067223.28189.25.camel@dv>
In-Reply-To: <1216067223.28189.25.camel@dv>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-ID: Gvh3R4ZGohZdzj8DmYADTbEWIs1EeccXVE-FXbdmI5bzDdKctLfpzfjcHMsXZtdgSs
X-TOI-MSGID: fe22358b-e7e1-4ae3-84c9-fafae159a572
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Next release?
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
X-List-Received-Date: Sun, 20 Jul 2008 21:10:34 -0000

Pavel Roskin wrote:
> On Mon, 2008-07-14 at 18:55 +0200, Christian Franke wrote:
>
>   
>> Thanks for considering Cygwin support for the next release.
>>
>> The first (and last) grub package released in the Cygwin distribution 
>> was based on grub codebase from 2008-03-26. My latest reasonably tested 
>> merge is ~2 month old. If desired, I can merge & test all remaining 
>> changes to current HEAD and post the patches for review soon.
>>     
>
> I'm sorry, I forgot that story.  It may be a more radical change than I
> expected.  Anyway, let's see what remains to be done.
>
>   

Meantime, I merged the Cygwin version to HEAD. First tests were successful.

LZMA works and is a real benefit. Core.img size was critical due to the 
large ntfs.mod. With LZMA, there is enough space for ntfscomp.mod and 
even more.

I posted the 3 remaining patches today, see:
[PATCH] grub-probe -t prefix, fix update-grub_lib for Cygwin
[PATCH] Kernel fixes for Cygwin
[PATCH] Build fixes for Cygwin

With these patches, Grub compiles & works out-of-the-box on Cygwin.

If there are no complaints, I will commit these in a week or so.

Christian



