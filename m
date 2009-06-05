Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MCgvY-0003z0-0c
	for mharc-grub-devel@gnu.org; Fri, 05 Jun 2009 17:26:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MCgvV-0003yp-Gm
	for grub-devel@gnu.org; Fri, 05 Jun 2009 17:26:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MCgvR-0003yd-5Z
	for grub-devel@gnu.org; Fri, 05 Jun 2009 17:26:13 -0400
Received: from [199.232.76.173] (port=40419 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MCgvQ-0003ya-Ux
	for grub-devel@gnu.org; Fri, 05 Jun 2009 17:26:08 -0400
Received: from mail-fx0-f217.google.com ([209.85.220.217]:44525)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MCgvQ-0003kJ-MI
	for grub-devel@gnu.org; Fri, 05 Jun 2009 17:26:08 -0400
Received: by fxm17 with SMTP id 17so1954393fxm.42
	for <grub-devel@gnu.org>; Fri, 05 Jun 2009 14:26:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=WVidmPPquEp6hEXeoo/QvUi+iBnYetDNoEzpDo+zEYg=;
	b=br9KmZjwNgqXOdL1QMOEBcNel8l0Dijkqg2JGEgDTa/QLenDWAQUaZ7f6qvmPjpwkU
	BsHWsG00QQFfTJXS5elt7pSkS5Y9i2wt8QzNxt72NI+2vdZcBUiuiWyubpW7ZKRlde8F
	Gc6IlSiOUChM+2NpfupLjMSei4kkEdljkPzK4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=s/Yq/3kTVhS5DAHKZFPnXyRmwWVzDxct8KtVxr+o9ODvAfONduHASG5v2R8UbfXfrF
	liUs8bOxNQiK2qSdTXxWtlAANFHDBnsz02+sV7EoEIW//orr4c5Gfv5VWW6+Tf0iKOY6
	9xamGO57V3+032BiwDivLUeHUFURjVdjDxBPc=
MIME-Version: 1.0
Received: by 10.204.117.16 with SMTP id o16mr3003229bkq.100.1244237167571; 
	Fri, 05 Jun 2009 14:26:07 -0700 (PDT)
In-Reply-To: <1244149667.3397.12.camel@fz.local>
References: <1244141869.3397.11.camel@fz.local>
	<1244149667.3397.12.camel@fz.local>
Date: Fri, 5 Jun 2009 23:26:07 +0200
Message-ID: <d7ead6de0906051426i7d0005cbv790e16bee66aab45@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] add a --disk-module option to grub-install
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
X-List-Received-Date: Fri, 05 Jun 2009 21:26:14 -0000

-        # generic method (used on coreboot)
+    if [ "$disk_module" = ata ] ; then
+        # generic method (used on coreboot and ata mod)
         uuid="`$grub_probe --target=fs_uuid --device ${grub_device}`"
         if [ "x${uuid}" = "x" ] ; then
-          echo "UUID needed on this platform, but the filesystem
containing ${grubdir} does not support UUIDs." 1>&2
+          echo "UUID needed on this platform and with ata mod, but
the filesystem containing ${grubdir} does not support UUIDs." 1>&2
IMO it would be better to remove "on this platform" part.
Otherwise patch looks ok, I will test it tomorrow
On Thu, Jun 4, 2009 at 11:07 PM, Felix Zielcke<fzielcke@z-51.de> wrote:
> Am Donnerstag, den 04.06.2009, 20:57 +0200 schrieb Felix Zielcke:
>> Here's a patch which adds --disk-module to grub-install for i386-pc to
>> make it easier for users to try out ata mod instead of biosdisk.
>
> Args I forgot the actual parsing of the option.
> --
> Felix Zielcke
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



-- 
Regards
Vladimir 'phcoder' Serbinenko


