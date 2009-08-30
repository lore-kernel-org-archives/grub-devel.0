Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MhlpY-0007hS-6Q
	for mharc-grub-devel@gnu.org; Sun, 30 Aug 2009 10:56:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MhlpT-0007fv-LC
	for grub-devel@gnu.org; Sun, 30 Aug 2009 10:56:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MhlpO-0007ea-9v
	for grub-devel@gnu.org; Sun, 30 Aug 2009 10:56:26 -0400
Received: from [199.232.76.173] (port=35215 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MhlpN-0007eO-7a
	for grub-devel@gnu.org; Sun, 30 Aug 2009 10:56:21 -0400
Received: from mail-yw0-f178.google.com ([209.85.211.178]:54856)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MhlpL-0006e3-Ml
	for grub-devel@gnu.org; Sun, 30 Aug 2009 10:56:20 -0400
Received: by ywh8 with SMTP id 8so344818ywh.14
	for <grub-devel@gnu.org>; Sun, 30 Aug 2009 07:56:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=cgdGp/kVJ7DihU2cJ/DonJ43k/tfbrLEF06AZ65FypQ=;
	b=dksg2EMRS8S03GYQo5kOaeI6GkWWfvY1Ow8/S9NdkXRij+94UtrOthI7BzRkfXX+bH
	HtOnQRM63dL96FSS94yyoAoSeNwYlkxEZocj+JltBDxn5d5vuF2EPlo3bQqemqwJZMcR
	xu7TnhQBgvaMybdjPSyDT7ix4W7FBQtbIi+KQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=v/yA5VguGUJ1/8uSCh92jCwkQoYVFhQI2ibjYS+YXMwXCEysB/ZMUVA5EUqRzEBxG9
	R5tf4JU3Qd248SLFGHpVv+1PEsI+pI50cf3sOIka6Lm04owX1PDAXEWJP49vHC3bHrTB
	6a9oZLkUJjt93xMLnmcJB0dIpi07qXMHntsGM=
MIME-Version: 1.0
Received: by 10.150.235.8 with SMTP id i8mr5592240ybh.329.1251644164889; Sun, 
	30 Aug 2009 07:56:04 -0700 (PDT)
In-Reply-To: <11FE1333-A972-45CF-B1CD-6362686774CA@zetam.org>
References: <894C77D2-2C31-46C5-86B7-4A0590048BFD@zetam.org>
	<11FE1333-A972-45CF-B1CD-6362686774CA@zetam.org>
Date: Sun, 30 Aug 2009 22:56:04 +0800
Message-ID: <ca0f59980908300756l5c628fabva6c8e515007fee8c@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [Bug Report] loadenv module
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
X-List-Received-Date: Sun, 30 Aug 2009 14:56:28 -0000

On Sat, Aug 29, 2009 at 10:03 PM, Yves Blusseau<blusseau@zetam.org> wrote:
>
>> Hi,
>>
>> i have compiled the current version of grub2 under OSX. I have an error
>> when using the loadenv module:
>> I don't have any grub.cfg file. When i was at the prompt i do a save_env
>> timeout and grub return me an "out of partition" error.
>>
>> I have created a newly grubenv with grub-editenv command before the test.
>>
>> I have check under qemu and OSX: same error. I was using a GPT drive and
>> the grubenv file is in a hfsplus partition.
>>
>> If i set a value with grub-editenv and try to load it from grub with the
>> load_env command, all is working well and the variable is import in the
>> environement.
>
> Another usefull information, the problem came from loadenv module compiled
> on OSX because if i take only the loadenv.mod compiled on linux it's work.

Hi,

This might be caused by some bug in objconv, you could try my github
repo that uses native converter and see if the problem is still there.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


