Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4cQy-0001R0-I9
	for mharc-grub-devel@gnu.org; Thu, 14 May 2009 11:01:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4cQv-0001Q3-JQ
	for grub-devel@gnu.org; Thu, 14 May 2009 11:01:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4cQv-0001Pj-5G
	for grub-devel@gnu.org; Thu, 14 May 2009 11:01:17 -0400
Received: from [199.232.76.173] (port=40685 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4cQu-0001Pg-Vv
	for grub-devel@gnu.org; Thu, 14 May 2009 11:01:17 -0400
Received: from ey-out-1920.google.com ([74.125.78.145]:40260)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M4cQu-0005kM-8b
	for grub-devel@gnu.org; Thu, 14 May 2009 11:01:16 -0400
Received: by ey-out-1920.google.com with SMTP id 13so318411eye.24
	for <grub-devel@gnu.org>; Thu, 14 May 2009 08:01:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cHuPX2rMM8saZhL4S28pFLWnYENtqNkElTBIYVBEsRU=;
	b=jROUhMASsL4eHczoiadzc1BATA4MWDOKovvYeqU43L2EXaAuVeLgq56zxQTY+BRNZZ
	Pa8o6vW4zM+dEBW2lNFKP53KjOzyAwm+mfH5vdj3YaNqC3z3pYQ4PurMILnyViJ3qOV3
	+UkDr25vpBtxJUF8RLDXEPXQEKuhNayd0J4sk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=qaBw7Lf/88cEqfSrSsRbU7LBz20/mH+goYBoQNaIqNAOTM75YfxYXtokkJ35GepC5Q
	UqyZ5EFoBuYMvDEqpVCAoIJup2odj8nRSesBbz8SoA1apn/G7yurNyZO1VXAuBY3I9z3
	YbvlzicxgX/rL2Q07sLsIs4JfkAis7cwy05I0=
MIME-Version: 1.0
Received: by 10.210.115.15 with SMTP id n15mr9997072ebc.79.1242313274862; Thu, 
	14 May 2009 08:01:14 -0700 (PDT)
In-Reply-To: <1242309828.12546.15.camel@mj>
References: <49E3E0FB.1070907@verizon.net> <1241409431.26483.33.camel@mj>
	<1241635288.4535.6.camel@accesodirecto.casa>
	<d7ead6de0905090217v4f25719dqb3adeec8a0e21e30@mail.gmail.com>
	<1241875621.22837.24.camel@accesodirecto.casa>
	<d7ead6de0905090704r6ecf8901xdd25ed6d22cab60c@mail.gmail.com>
	<1241883761.22837.97.camel@accesodirecto.casa>
	<1242265918.21129.27.camel@mj>
	<d7ead6de0905132349g3fcee9e1ja0e432e6a7be5252@mail.gmail.com>
	<1242309828.12546.15.camel@mj>
Date: Thu, 14 May 2009 17:01:14 +0200
Message-ID: <d7ead6de0905140801k6e2b1715yd7c3b6a3cfa93217@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: status grub2 port of grub-legasy map command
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
X-List-Received-Date: Thu, 14 May 2009 15:01:17 -0000

On Thu, May 14, 2009 at 4:03 PM, Pavel Roskin <proski@gnu.org> wrote:
> On Thu, 2009-05-14 at 08:49 +0200, Vladimir 'phcoder' Serbinenko wrote:
>> Hello, I had two clear oppositions which weren't resolved. I don't
>> believe that merge patches screwing up the pendin oppositions is a
>> good practice. The opposition about declaration is based on another
>> handlers how it is used accross grub. Opposition about calling
>> biosdisk is technically relevant. Or perhaps I should start committing
>> anything without discussion?
>> Here is a fix patch. Could I commit it even if there will be oppositions=
?
>
> I'm sorry, I didn't realize you were opposed to the patch. =A0I assumed
> that you just wanted to make some improvements. =A0Nobody was against the
> drivemap command in principle. =A0The discussion was about minor details.
Ok. Sorry for my harsh reaction. Now I'm under a lot of stress.
>
> I'm fine with the change from "const void" to "const char", but we need
> to remove a preceding comment about void labels.
It's not that I'm opposed to void in principle. Just using the same
constructions to do the same things in different files makes code
easier to learn and port
>
> As for the parse_biosdisk() change, I'd like to see an explanation.
The explanation is that if user uses ata or usbms code and code calls
biosdisk, BIOS may issue a command which may conflict with ata/usbms.
Unfortunately it's not a scenario we're able to circumvent (BIOS is
headache) so I prefer to err on a safe side
>=A0I
> understand you want to allow remapping invalid devices, and I'm fine
> with that. =A0But then list_mappings() should be changed accordingly and
> revparse_biosdisk() may need to be eliminated.
>
Ok. Will have a look at it this weekend
>> > Logic in uninstall_int13_handler() has been fixed.
>> >
>> Which logic fix?
>> Other than variable rename it seems to be identical to Javier Mart=EDn's=
 patch
>
> No, it was:
>
> =A0if (grub_drivemap_int13_oldhandler !=3D 0)
> =A0 =A0return GRUB_ERR_NONE;
>
> The code was refusing to uninstall the handler if it was installed.
>
> I checked the logic by patching the chainloader code to return instead
> of giving control to the bootsector.
>
Ok, didn't notice it. Thanks
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


