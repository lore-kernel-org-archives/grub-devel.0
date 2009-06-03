Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MBmk7-0005ss-PC
	for mharc-grub-devel@gnu.org; Wed, 03 Jun 2009 05:26:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MBmk5-0005sf-90
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:26:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MBmk0-0005rw-CS
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:26:40 -0400
Received: from [199.232.76.173] (port=40839 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MBmk0-0005rt-3n
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:26:36 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:43671)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MBmjz-0008Tj-Ne
	for grub-devel@gnu.org; Wed, 03 Jun 2009 05:26:35 -0400
Received: by fxm17 with SMTP id 17so9979468fxm.42
	for <grub-devel@gnu.org>; Wed, 03 Jun 2009 02:26:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=82DA4wWJD/K3bFpKFzhcsOqXc7IWlhOCSAWwyQlR5PI=;
	b=mS/23+if2Yx44dzTkcIIMZqsBKbQjSFQNc77vtfA8LqyglqaXT5c+Ok0rrgKXZ94wQ
	PXYnQMyQFuEl9pGh/qRppR7WJd5yRyEV3KKGbQRzRYW+VQrCNPxVwZMSgR8D5txe59s1
	Fp0Jm6uceteMAMegSCD0/Z+zGalLGwDmi6z2k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=QEXiTyKeqUTGdXLRkWuaIygV0kQPl6NdBA3lX4X2Qrd6hz0kXgixDKFJBU6NhRiXbV
	fbSAF9MDk1eq78YOxCpFhfk1WiwZt64TEFG7MIHam1JayN7nYnMp7CqjF78Xnl3RjiVE
	LSLlOlr2XhAHBoQHk93IVmBpPFHPC0VuaXW5s=
MIME-Version: 1.0
Received: by 10.204.31.78 with SMTP id x14mr718347bkc.3.1244021194628; Wed, 03 
	Jun 2009 02:26:34 -0700 (PDT)
In-Reply-To: <1244015775.2297.46.camel@akroma.ephaone.org>
References: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
	<20090207210244.GL988@thorin>
	<7A5F880B-2772-4E4F-AD16-BC861AACC216@mandriva.org>
	<d7ead6de0906010311i7163f9e7n3b5f0ba5d3d450e4@mail.gmail.com>
	<1244015775.2297.46.camel@akroma.ephaone.org>
Date: Wed, 3 Jun 2009 11:26:34 +0200
Message-ID: <d7ead6de0906030226p5b7683c3n49816dec95424624@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] support of hfsx ( case comparaison )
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
X-List-Received-Date: Wed, 03 Jun 2009 09:26:41 -0000

> Well, thanks for taking time to review :)
You're welcome
>
> Just for my own curiosity, isn't the inlining of function automatic with
> gcc and recent compiler ?
It is. However if you want to be sure better to say it explicitely
>
>> @@ -218,6 +228,7 @@ struct grub_hfsplus_data
>>    /* This is the offset into the physical disk for an embedded HFS+
>>       filesystem (one inside a plain HFS wrapper).  */
>>    int embedded_offset;
>> +  int catalog_cmp_key;
>> Where is this used? I see that you set it to a value but don't see you
>> actually using it
>
> in grub_hfsplus_is_case_insentive, in the case of GRUB_HFSPLUSX_MAGIC :
>
> +      case GRUB_HFSPLUSX_MAGIC:
> +        return data->catalog_cmp_key == GRUB_HFSPLUSX_CASEFOLDING;
>
Ok. I see a two last problems with your patch:
+  grub_uint32_t clump_size;  // ignored
We use /* Ignored.  */ style of comments
@@ -3106,7 +3112,6 @@
        (freetype_libs): Likewise.

        * util/grub-mkfont.c: New file.
-
Bogus hunk
>
> --
> Michael Scherer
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


