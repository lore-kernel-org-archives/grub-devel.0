Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KGz3H-0006W7-Oa
	for mharc-grub-devel@gnu.org; Thu, 10 Jul 2008 12:31:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KGz3F-0006Vo-Gi
	for grub-devel@gnu.org; Thu, 10 Jul 2008 12:31:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KGz3A-0006Qg-SD
	for grub-devel@gnu.org; Thu, 10 Jul 2008 12:31:24 -0400
Received: from [199.232.76.173] (port=60087 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KGz3A-0006QR-NE
	for grub-devel@gnu.org; Thu, 10 Jul 2008 12:31:20 -0400
Received: from ti-out-0910.google.com ([209.85.142.191]:10328)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KGz3A-000563-1J
	for grub-devel@gnu.org; Thu, 10 Jul 2008 12:31:20 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1395332tia.10
	for <grub-devel@gnu.org>; Thu, 10 Jul 2008 09:31:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=qg3Aip6L8bLbMqZfcIFMzOHSCwbTMEm3RMI+n6I/ay4=;
	b=mFSeDTTPcrGsxHeBkKtxgTo0pc3fXzd7gznCSS8o0LMAoTMxvi8HoS2vUUG5NeutEe
	EClTEMWEnZvd5U49iNph8BmnmkJLGUP+aIiwEcrwIsLqFJgf7teuQQPcYtbLI9C7/Chs
	CMi09hA+EJbMcW0YiTJxGE+zfnE2+Fw7fEwTs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=c3SRyIbxlku8OwA/HqDm5b/gTI1gpIbBJLNCtTEgf0GfpDhLAV4hJvm+fCMnwodJD+
	LJJtjd3B5TJk19tJOfU835Ce03Gjc+N7FRSkHZVbAccVdxhNVDAe4GsCF65jHDmU9kTX
	gReouP/nLIdl61RWre9H6+jXn8yn0oK7qGlow=
Received: by 10.110.47.17 with SMTP id u17mr5422867tiu.49.1215707478154;
	Thu, 10 Jul 2008 09:31:18 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 10 Jul 2008 09:31:18 -0700 (PDT)
Message-ID: <ca0f59980807100931k683d60edpccc8ba80d231a7f4@mail.gmail.com>
Date: Fri, 11 Jul 2008 00:31:18 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4876323D.6020703@isaac.cedarswampstudios.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <48762C0A.9060201@isaac.cedarswampstudios.org>
	<20080710114900.jom7clri80oswosk-cebfxv@webmail.spamcop.net>
	<4876323D.6020703@isaac.cedarswampstudios.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] GRUB Loading message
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
X-List-Received-Date: Thu, 10 Jul 2008 16:31:26 -0000

On Fri, Jul 11, 2008 at 12:01 AM, Isaac Dupree
<id@isaac.cedarswampstudios.org> wrote:
> Pavel Roskin wrote:
>>
>> Quoting Isaac Dupree <id@isaac.cedarswampstudios.org>:
>>
>>> As per the "GRUB Loading kernel" discussion (interpreting silence as
>>> "send a patch").  I guess I need to write a ChangeLog entry, is there
>>> anything telling me how to do that?  I looked at other examples on this
>>> list and wasn't sure how to apply them here.  Is there anything else
>>> I'm missing?  I forgot to test that it does anything more than compile,
>>> is there some way to test in an emulator (documented somewhere?  Maybe
>>> QEMU, parted etc. work with a file as a whole set of partitions?)
>>
>> It's already applied (with small "l").  I should have posted it to the
>> list, sorry.
>>
>
> Odd, I didn't see it changed in boot/i386/pc/diskboot.S when I do `cvs up`?
>  Or have we switched over to SVN now?(in which case what svn co should I
> do?)

Hi,

It have switched to svn now, cvs is not updated anymore. But there is
a small issue, email notification is not working at the moment, you
need to run svn update once in a while to discover new commits. Is
there similar function in the git mirror ? Perhaps we can use that
until  svn notification works.

-- 
Bean


