Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KXCtq-0005k0-9C
	for mharc-grub-devel@gnu.org; Sun, 24 Aug 2008 06:32:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KXCtl-0005hl-Qv
	for grub-devel@gnu.org; Sun, 24 Aug 2008 06:32:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KXCtj-0005g8-Jz
	for grub-devel@gnu.org; Sun, 24 Aug 2008 06:32:41 -0400
Received: from [199.232.76.173] (port=57848 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KXCtj-0005fp-89
	for grub-devel@gnu.org; Sun, 24 Aug 2008 06:32:39 -0400
Received: from rv-out-0708.google.com ([209.85.198.250]:25219)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lordhabbit@gmail.com>) id 1KXCti-0005P4-DO
	for grub-devel@gnu.org; Sun, 24 Aug 2008 06:32:38 -0400
Received: by rv-out-0708.google.com with SMTP id k29so1163711rvb.6
	for <grub-devel@gnu.org>; Sun, 24 Aug 2008 03:32:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=hBc8rnvzZSQ/Jhb45kYPbm1EVUulvM+2OdSatzSMd6I=;
	b=QBxWjcs/klNOez2TLel9mtPVgC1syKsVpuaGJRrAHfeLH9DM8IJYqzhSZPxpqe4SfD
	4SdT+7oiZNItKKNM4FKtZPwwewXAGR4c71BOhzyby5LuR4WCMUL/VENvq6Sy3+46SsH5
	j/GOoxarE2BvXMUacnLEl4SPUrw6eglGbKVAM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=gC9qXZdf1tuMgVFfwcn+lVetCnmZiwLKBp/UdeqU7Gq41kg/eqgO0j3JVitikvzd7m
	9uz5cMQyGhrJ27+GSDTaefMmzMhu8V9rGJGQt1ViJTERbvM3YqiDnSQU96DZxMtU4kkT
	hqG1iPnO/OCl6YBu+8L4lHJEVWIbTh00bTEYs=
Received: by 10.141.53.4 with SMTP id f4mr1525542rvk.82.1219573956867;
	Sun, 24 Aug 2008 03:32:36 -0700 (PDT)
Received: by 10.140.140.19 with HTTP; Sun, 24 Aug 2008 03:32:36 -0700 (PDT)
Message-ID: <bda1cfca0808240332r1a035d48y3a733151033f5cf2@mail.gmail.com>
Date: Sun, 24 Aug 2008 12:32:36 +0200
From: "=?UTF-8?Q?Javier_Mart=C3=ADn?=" <lordhabbit@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <2B1377C7-7692-419B-885D-A6F96A7CB40A@flyn.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <D66EB55D-9B5F-443D-BFBC-55A159876879@flyn.org>
	<20080823120218.GB29813@thorin>
	<2B1377C7-7692-419B-885D-A6F96A7CB40A@flyn.org>
X-detected-kernel: by monty-python.gnu.org: Error: [-] ERROR:
	/var/run/p0f.sock: Connection refused
Subject: Re: Modifying GRUB to read DMI data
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
X-List-Received-Date: Sun, 24 Aug 2008 10:32:43 -0000

2008/8/24 W. Michael Petullo <mike@flyn.org>:
>>> I am interested in modifying GRUB to read DMI data from my BIOS
>>> (i.e., the data dmidecode reads). The SMBIOS specification seems to
>>> state that the Plug-n-Play function interface is deprecated while the
>>> table-based interface requires a processor running in 32- or 64-bit
>>> protected mode. Does anyone know where I could find information on a
>>> non-deprecated method to read DMI data while in real mode?
>>
>> But you just said this can be done by parsing tables in i386 32-bit mode,
>> why not just do that?
>>
>> Btw, which information do you need to obtain from there?
>
> I was under the impression that the DMI tables could be stored above 1MB,
> and that these memory locations were not easily accessible when in real
> mode.
>
> I have now found that, at least in my hardware's case, the DMI tables are
> below 1MB and easily read. Is this the case for all hardware?
>
> I have a client that has a piece of hardware that provides an electronic key
> via DMI when a physical key is inserted into the device. I am writing a
> command that will read that key and store it in GRUB's environment for
> Michael Gorven's LUKS module to pick up.
>
> Mike
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

The environment of a GRUB module is 32-bit pmode - you can "directly"
access DMI: why do you need real mode?

-Habbit


