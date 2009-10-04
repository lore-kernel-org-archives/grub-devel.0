Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MuXPg-0001hk-04
	for mharc-grub-devel@gnu.org; Sun, 04 Oct 2009 16:10:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MuXPc-0001gJ-Cq
	for grub-devel@gnu.org; Sun, 04 Oct 2009 16:10:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MuXPV-0001dt-JV
	for grub-devel@gnu.org; Sun, 04 Oct 2009 16:10:30 -0400
Received: from [199.232.76.173] (port=41266 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MuXPV-0001dj-Av
	for grub-devel@gnu.org; Sun, 04 Oct 2009 16:10:25 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:56748)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MuXPV-0004jf-11
	for grub-devel@gnu.org; Sun, 04 Oct 2009 16:10:25 -0400
Received: by pxi40 with SMTP id 40so2649045pxi.24
	for <grub-devel@gnu.org>; Sun, 04 Oct 2009 13:10:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=M9IkZv2Q9D0rcCSeCgO3HWRU/iElJ7evWvMCbcCbpDM=;
	b=CGZCWvWq7W6eEBdf1Q6ZVbM6VJTOVhU+zbw0j5Qu2/Io5BQYdeExgk12fG4My/yXmR
	bV/sxUARMu0Gk0cx69eFBAqg1KSy0KF+ZpIgu9Lf7SAy6C+d7X3sNy8P9Pj17RyEfTaN
	SdVikj/OCQMgePGQelpXwpieFYiSYL7av9L+c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=USzYvNhwO+Qs+2AouuywmLaNq5s4n/tS3WLLYWdQhcqApb5GcG4OMVMQkZaq85rL9z
	UjWTPPduQpL6EKvO3c3an+ef/Zjk9uE9DBviBfToNC8EUF7oR3cRDblx7E5BoFFMTt7V
	0qPnYOCsV2WgCleFryk3ssoSxna/UVLplSsts=
MIME-Version: 1.0
Received: by 10.141.19.5 with SMTP id w5mr853804rvi.293.1254687024411; Sun, 04 
	Oct 2009 13:10:24 -0700 (PDT)
In-Reply-To: <4AC8DB16.70100@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<ca0f59980909271139l166097d9vaa50ea2ceabc6971@mail.gmail.com>
	<4ABFB39E.8020105@zbh.uni-hamburg.de>
	<4AC7A1A8.6080901@zbh.uni-hamburg.de>
	<ca0f59980910031317u58bced91y1331165aaaf7cc93@mail.gmail.com>
	<4AC7BA2D.20106@zbh.uni-hamburg.de>
	<48f46e890910031958u6f91e482t3bbad03bdd327257@mail.gmail.com>
	<4AC8B4F1.8030306@zbh.uni-hamburg.de>
	<ca0f59980910040749y1a71473ev4c7537c82924fba5@mail.gmail.com>
	<4AC8DB16.70100@zbh.uni-hamburg.de>
Date: Mon, 5 Oct 2009 04:10:24 +0800
Message-ID: <ca0f59980910041310h4d9fbd5dveb9ccbf7881dc116@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 04 Oct 2009 20:10:34 -0000

On Mon, Oct 5, 2009 at 1:27 AM, Stefan Bienert
<bienert@zbh.uni-hamburg.de> wrote:
> Bean wrote:
>> On Sun, Oct 4, 2009 at 10:45 PM, Stefan Bienert
>> <bienert@zbh.uni-hamburg.de> wrote:
>>> Peter Cros wrote:
>>>> There is a grub.efi binary with the double buffering fix and menutest =
=A0from
>>>> Bean here on Ubuntuforms.org apple mac subforum thread
>>>>
>>>> grub2 EFI boot loader internal/external booting post #1054
>>>>
>>>> http://ubuntuforums.org/showpost.php?p=3D8034856&postcount=3D1054
>>>>
>>>>
>>> OK, I tried that, but only with little success.
>>> I get a very distorted screen on boot. And iThis seems not to depend on
>>> whether I pull in the 'menu' stuff mentiod in the ubuntuforum thread or
>>> not. But at least the system stays in a bootable state and I get a sort
>>> of graphical term ;-)
>>
>> Hi,
>>
>> What's your video card, intel or nvidia ?
>>
>
> Nvidia.

Hi,

I found a small bug that could be the cause, please try the latest
code from menu branch. I also upload the binary file to ubuntu forum
in case you don't want to compile it yourself.

--=20
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


