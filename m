Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mcz9N-0001tp-L7
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2009 06:09:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mcz9K-0001qS-Aj
	for grub-devel@gnu.org; Mon, 17 Aug 2009 06:09:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mcz9F-0001l9-OT
	for grub-devel@gnu.org; Mon, 17 Aug 2009 06:09:09 -0400
Received: from [199.232.76.173] (port=50109 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mcz9F-0001kV-0N
	for grub-devel@gnu.org; Mon, 17 Aug 2009 06:09:05 -0400
Received: from mail-fx0-f219.google.com ([209.85.220.219]:56104)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mcz9E-0006pE-Md
	for grub-devel@gnu.org; Mon, 17 Aug 2009 06:09:04 -0400
Received: by fxm19 with SMTP id 19so2329768fxm.2
	for <grub-devel@gnu.org>; Mon, 17 Aug 2009 03:09:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=rXdkAIZFWN4Alc8ATYGE+OzD9q1jyvAbYg5CW3VAFbU=;
	b=hm5yQ5DKOdvquFwreUpE/kcMOROXi19bFqjbIpeiI4yHfgd1O2yIt4KIo2wj6979Or
	luhFYLqP5KhYBNfI+eeqDfeJVvz3aybkId7yMSFHym6Zcx51Vics4LV8s9gbUWUMX4IS
	zYrfnhvM9055nicW757ADzy1jhgIvFm9HAk1k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=JW7k28iUfBFF+kJhDNIU0sGlHvKUCbCWtmaO7GTYaXF6nsJ3qmztnA4oo/v85y0FdU
	/bOaYhDOjAW2UYeTbROWWTCyHGjmukPKGI/AD+NUoDO4xBDKKOadbYn2B8MO42iuK8MV
	haKvhMpaQUR9gygqfkymXVb9Q2XDgFUXOBnUA=
MIME-Version: 1.0
Received: by 10.204.161.197 with SMTP id s5mr2553644bkx.8.1250503743340; Mon, 
	17 Aug 2009 03:09:03 -0700 (PDT)
In-Reply-To: <806dafc20908161802y58934067jf2ebdffa753af403@mail.gmail.com>
References: <806dafc20908161802y58934067jf2ebdffa753af403@mail.gmail.com>
Date: Mon, 17 Aug 2009 12:09:03 +0200
Message-ID: <d7ead6de0908170309ra07e144x2a9e4fdf51c1e65b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Large disk support for XFS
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
X-List-Received-Date: Mon, 17 Aug 2009 10:09:10 -0000

On Mon, Aug 17, 2009 at 3:02 AM, Monty Montgomery<xiphmont@gmail.com> wrote:
> After applying the patch, "grub-probe -v -t fs /" and "grub-install
> /dev/sda" both succeed without incident on the 6TB XFS volume.
> However, upon reboot:
>
> GRUB loading.
> Welcome to GRUB!
>
> Entering rescue mode....
> error: out of disk
> grub rescue>
>
Looks like biosdisk is unable to access post-2TiB. Can you try with
ata.mod? (by adding --disk-module=ata to grub-install line)
> At this point I tried 'help' and was told:
>
> Unknown command 'help'
> Try 'help' for usage
> grub rescue>
>
> ...so something still appears to be wrong (perhaps between chair and monitor?)
>
> Thanks for the help thusfar,
> Monty
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


