Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UHesz-0000Ic-Ru
	for mharc-grub-devel@gnu.org; Mon, 18 Mar 2013 14:34:17 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36909)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <forega17@gmail.com>) id 1UHest-0000G1-Q5
	for grub-devel@gnu.org; Mon, 18 Mar 2013 14:34:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <forega17@gmail.com>) id 1UHeso-00017I-KQ
	for grub-devel@gnu.org; Mon, 18 Mar 2013 14:34:11 -0400
Received: from mail-qa0-f49.google.com ([209.85.216.49]:41992)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <forega17@gmail.com>) id 1UHeso-000172-EE
	for grub-devel@gnu.org; Mon, 18 Mar 2013 14:34:06 -0400
Received: by mail-qa0-f49.google.com with SMTP id o13so1852233qaj.15
	for <grub-devel@gnu.org>; Mon, 18 Mar 2013 11:34:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:sender:x-google-sender-delegation
	:in-reply-to:references:date:x-google-sender-auth:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=VcQKSuaRT8S1zU+2OIF0Vad4KTSz/QBV4sTwVtPaEl8=;
	b=WbU6F7pB2sZV+nAE2teAbzXxtINyUsjUVm1J6IjAfdBx0x0K4Lk4vhK0BubHbJtuUw
	gKq5CrdUS943FVJWpWL1Gj+4h7yriIL0U3lup39IyY6zO//TolU5gyrINicD0oVQVlRO
	omQe3QR+yIhhRsA5/UEovxp5qFfe/MlVQl4H+vuJ29BgyvWvD9cjxBDvUerdYPOBtYRR
	xbGw5dFNhdwxJxMg/M/i8+2OMXNVo3gkKsVFUCAbwruyMzUGMzoGdCJroBMNjEwDnJOy
	ZKPF6WpTfqpSXwuuz9HLb3uGzPQJQg1fc2dX67ySFlkXLsXP4Z2h8w4c5nSa9CFTjPL2
	MjvQ==
MIME-Version: 1.0
X-Received: by 10.224.199.70 with SMTP id er6mr21525533qab.19.1363631645784;
	Mon, 18 Mar 2013 11:34:05 -0700 (PDT)
Sender: koronas.foton@gmail.com
X-Google-Sender-Delegation: koronas.foton@gmail.com
Received: by 10.49.15.137 with HTTP; Mon, 18 Mar 2013 11:34:05 -0700 (PDT)
In-Reply-To: <2A9C3A6A-24A5-4E5E-B775-7A690447A875@colorremedies.com>
References: <20130304191935.GF20462@csclub.uwaterloo.ca>
	<5134F71F.1040300@gmail.com>
	<20130304194307.GJ20462@csclub.uwaterloo.ca>
	<DA9F8AC9-ACE8-4028-A3C6-A699F0402B7E@colorremedies.com>
	<51359D36.1040105@gmail.com>
	<4C3F5BBE-86BD-488F-A5FE-9D834B428189@colorremedies.com>
	<20130315063812.4b84a40f@opensuse.site>
	<F2178D57-BC75-441E-A02C-7CF32A94C0FB@colorremedies.com>
	<20130315145129.GA1271@csclub.uwaterloo.ca>
	<318BCF38-E9A6-4AE3-907B-21F22CC00A4B@colorremedies.com>
	<20130315175343.GB1271@csclub.uwaterloo.ca>
	<2A9C3A6A-24A5-4E5E-B775-7A690447A875@colorremedies.com>
Date: Mon, 18 Mar 2013 22:34:05 +0400
X-Google-Sender-Auth: GT_0s3kbVwzd96SlazoldTUWLgE
Message-ID: <CAN+r_444KSB_dZeSd6cRjxqpfeuUWdMaTut=z0obtzBra0rTeQ@mail.gmail.com>
Subject: Re: USB3 3TB HDD boot
From: Bob Lemar <forega17@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.216.49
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
X-List-Received-Date: Mon, 18 Mar 2013 18:34:15 -0000

Guys, forget about 4K sectors. The problem is starting USB attached drive.

On Fri, Mar 15, 2013 at 10:38 PM, Chris Murphy <lists@colorremedies.com> wr=
ote:
>
> On Mar 15, 2013, at 11:53 AM, Lennart Sorensen <lsorense@csclub.uwaterloo=
.ca> wrote:
>
>> On Fri, Mar 15, 2013 at 09:59:22AM -0600, Chris Murphy wrote:
>>
>>> If I want to see just the GPT header, which while only ~92 bytes, by sp=
ec it gets its own sector, there's far less superfluous information using a=
 bs of 512 bytes than 4096 bytes.
>>
>> True, although the drive has to read 4096 bytes no matter how much you
>> ask for.
>
> OK.
>
> In any case, these drives are floating around, and with at least one comp=
any's firmware (of unknown affected models) it causes a hang when trying to=
 boot Windows. If the CSM-BIOS method is used to install Linux, I'd expect =
that to hang as well when such a drive is attached. I think it's reasonable=
 to expect more strange behaviors as a result of these drives.
>
> Chris Murphy
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--
Best regards, Bob

