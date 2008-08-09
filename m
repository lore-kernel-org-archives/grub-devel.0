Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KRkdK-0000mN-Rf
	for mharc-grub-devel@gnu.org; Sat, 09 Aug 2008 05:21:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KRkdE-0000lK-1h
	for grub-devel@gnu.org; Sat, 09 Aug 2008 05:21:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KRkd9-0000jk-6Q
	for grub-devel@gnu.org; Sat, 09 Aug 2008 05:21:03 -0400
Received: from [199.232.76.173] (port=42143 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KRkd8-0000jV-RH
	for grub-devel@gnu.org; Sat, 09 Aug 2008 05:20:58 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:62402)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KRkd8-0006Bq-Ca
	for grub-devel@gnu.org; Sat, 09 Aug 2008 05:20:58 -0400
Received: from [85.180.8.77] (e180008077.adsl.alicedsl.de [85.180.8.77])
	by mrelayeu.kundenserver.de (node=mrelayeu6) with ESMTP (Nemesis)
	id 0ML29c-1KRkcw21a2-0001hw; Sat, 09 Aug 2008 11:20:47 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <489CB710.6020902@t-online.de>
References: <g7h257$r1l$1@ger.gmane.org> <20080808110942.GA14136@thorin>
	<489C431F.3020809@t-online.de> <1218202654.4203.7.camel@fz.local>
	<489CB710.6020902@t-online.de>
Content-Type: text/plain
Date: Sat, 09 Aug 2008 11:20:47 +0200
Message-Id: <1218273647.4242.15.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/AHRFsFYdFjSk4e67dYvnLgo0fK76u/Khrfdd
	wpED1GV/R1oF+Sx5hrXR/ZDCNjMEs9054rInOaUrjmuYi7relM
	hwK32JikjImlgSHrm7fcxdX+2o0z131
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: bug: cygwin support breaks cross compiles on cygwin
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
X-List-Received-Date: Sat, 09 Aug 2008 09:21:05 -0000


Hello,

Am Freitag, den 08.08.2008, 23:13 +0200 schrieb Christian Franke:
> 
> I agree. I posted a patch which handles both grub.d/10_windows and 
> grub-pe2elf.
> 

Thanks I even saw that mail before this.
I even reverted now my rm -f 10_windows change to current Debian trunk,
but to commit I wait untill your patch is commited upstream ;)



