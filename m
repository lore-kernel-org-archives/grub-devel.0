Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FHimS-0002KF-1a
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2006 09:39:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FHimQ-00029Y-EC
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:39:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FHimN-0001kq-8o
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:39:45 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FHimM-0001g3-Po
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:39:42 -0500
Received: from [131.246.120.5] (helo=mailgate1.uni-kl.de)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA:32) (Exim 4.52) id 1FHipf-0008IP-RH
	for grub-devel@gnu.org; Fri, 10 Mar 2006 09:43:08 -0500
Received: from itwm2.itwm.fhg.de (itwm2.itwm.fhg.de [131.246.191.3])
	by mailgate1.uni-kl.de (8.13.4/8.13.4/Debian-3) with ESMTP id
	k2AEdXkv032474
	(version=TLSv1/SSLv3 cipher=EDH-RSA-DES-CBC3-SHA bits=168 verify=NOT)
	for <grub-devel@gnu.org>; Fri, 10 Mar 2006 15:39:34 +0100
Received: from mail2.itwm.fhg.de ([131.246.191.79]:51415)
	by itwm2.itwm.fhg.de with esmtps (TLSv1:DES-CBC3-SHA:168)
	(/C=DE/ST=Rheinland-Pfalz/L=Kaiserslautern/O=Fraunhofer
	ITWM/OU=SLG/CN=mail2.itwm.fhg.de/Email=postmaster@itwm.fraunhofer.de)(verified=1)
	(Exim 4.51 #1) id 1FHimD-0000JP-PV
	for grub-devel@gnu.org; Fri, 10 Mar 2006 15:39:33 +0100
Message-ID: <44118FA5.4040108@itwm.fraunhofer.de>
Date: Fri, 10 Mar 2006 15:39:33 +0100
From: Martin Vogt <vogt@itwm.fraunhofer.de>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US; rv:1.7.11) Gecko/20050727
X-Accept-Language: en, de
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <44100C67.6000402@itwm.fraunhofer.de> <878xriwfyv.fsf@xs4all.nl>
In-Reply-To: <878xriwfyv.fsf@xs4all.nl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-ITWM-Scanned-By: mail2.itwm.fhg.de
Subject: Re: Status of UNDI Support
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
X-List-Received-Date: Fri, 10 Mar 2006 14:39:46 -0000

Marco Gerards wrote:
> Martin Vogt <vogt@itwm.fraunhofer.de> writes:
>
> Hi Martin,
>
>   
>> I just tried pxegrub2, but I found out that the network support
>> is missing. (can load pxegrub, but no menu.lst or kernel etc....)
>>
>> My experience with grub1 and the etherboot based nic support,
>> is that it does not work well, so I still use pxelinux.
>> I always thought that grub2 wont use etheboot and only supports UNDI,
>> like pxelinux.
>>     
>
> At the moment GRUB 2 does not support networking.  But we are working
> on that.
>
>   
>> Isnt it possible to re-use some UNDI support from pxelinux and put it
>> into grub2?
>>     
>
> I don't know.  I think it is better that we write it ourselves, it
> does not appear too hard to implement...
>
>   
Hi Marco,

thanks for your reply. I read a bit grub2-devel and found out that there
are some thoughts about linuxbios support.
I dont know if linuxbios has some abstraction for network access.
Usually (clusterenvironment) you get linuxbios with the right
etherboot  prom installed. The normal way for installing is
booting an .ebi installer.
The other way which somtimes is used, you go over pxe to
the right etherboot image and then load an ebi.
Only as an idea: It would be great if one grub binary could
work on then UNDI layer and the etherboot layer (if there is any).

But I dont know if this is possible at all.

regards,

Martin




