Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TQLqr-0002V0-Kd
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2012 13:31:45 -0400
Received: from eggs.gnu.org ([208.118.235.92]:51254)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TQLqp-0002Uu-Oj
	for grub-devel@gnu.org; Mon, 22 Oct 2012 13:31:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TQLqo-00079N-Iu
	for grub-devel@gnu.org; Mon, 22 Oct 2012 13:31:43 -0400
Received: from e4.ny.us.ibm.com ([32.97.182.144]:37653)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TQLqo-00078v-EL
	for grub-devel@gnu.org; Mon, 22 Oct 2012 13:31:42 -0400
Received: from /spool/local
	by e4.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Mon, 22 Oct 2012 13:31:36 -0400
Received: from d01dlp01.pok.ibm.com (9.56.250.166)
	by e4.ny.us.ibm.com (192.168.1.104) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Mon, 22 Oct 2012 13:30:56 -0400
Received: from d01relay07.pok.ibm.com (d01relay07.pok.ibm.com [9.56.227.147])
	by d01dlp01.pok.ibm.com (Postfix) with ESMTP id 768B338C8068
	for <grub-devel@gnu.org>; Mon, 22 Oct 2012 13:30:20 -0400 (EDT)
Received: from d01av03.pok.ibm.com (d01av03.pok.ibm.com [9.56.224.217])
	by d01relay07.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	q9MHUJWx42205412
	for <grub-devel@gnu.org>; Mon, 22 Oct 2012 13:30:19 -0400
Received: from d01av03.pok.ibm.com (loopback [127.0.0.1])
	by d01av03.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	q9MHUI3u000518
	for <grub-devel@gnu.org>; Mon, 22 Oct 2012 15:30:18 -0200
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av03.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	q9MHUHRX000453
	for <grub-devel@gnu.org>; Mon, 22 Oct 2012 15:30:18 -0200
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id C63C11600B0E; Mon, 22 Oct 2012 13:30:17 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.235.130]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Mon, 22 Oct 2012 13:30:17 -0400
Date: Mon, 22 Oct 2012 13:30:17 -0400
Message-ID: <20121022133017.Horde.UPexMZir309QhYKpIRXChBA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: for ppc, include all modules in the core image
References: <20121016062854.Horde.IYLUrZir309QfTbmkvaCoBA@imap.linux.ibm.com>
	<508045A6.6040309@gmail.com>
In-Reply-To: <508045A6.6040309@gmail.com>
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
MIME-Version: 1.0
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 12102217-3534-0000-0000-00000E132418
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 32.97.182.144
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
X-List-Received-Date: Mon, 22 Oct 2012 17:31:45 -0000


Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:

> On 16.10.2012 12:28, Paulo Flabiano Smorigo/Brazil/IBM wrote:
>
>> Hi all!
>>
>> This patch implements the solution suggested by Gustavo Luiz Duarte
>> <gustavold@linux.vnet.ibm.com>:
>>
>> Adding more modules to be built-in to the grub core ELF is easy. It is a
>> parameter passed by grub2-install to grub2-mkimage. However, there is a
>> downside
>> on adding many modules to the core ELF: they are fully initialized in
>> the grub's
>> first stage. It means you could hit a bug on a module you don't need and
>> end up
>> with a non-bootable system.
>>
>> Another downside is that you wouldn't get updates for these built-in
>> modules, as
>> updating the grub2 package only updates the modules residing in /boot
>> and not
>> the grub core ELF in the PReP partition.
>>
>> A proper solution would be to add to grub the ability of having built-in
>> *inactive* modules which would be loaded and initialized only on demand
>> (i.e.
>> explicitly calling the insmod command).
>>
>
> This is what memdisk does (i.a.). Why do you need anything else?
>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko

Hi phcoder,

Thanks for the reply. I studied memdisk and tried to use grub-mkstandalone
but the idea used in this patch is different. It's like a plan B just in
case /boot isn't found. It gives the "grub rescue" a new level of recovery,
increasing the chances to fix the system. This extra modules is stored in a
different area and will *only* be used in this case.

Otherwise, the normal modules, inside /boot, will be used normally and If
there is an update or if grub.cfg changes, the new files will be used.

Best regards,
-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group


