Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB4Ul-0006fI-3C
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 06:11:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB4Ui-0006er-8M
	for grub-devel@gnu.org; Mon, 01 Jun 2009 06:11:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB4Ud-0006cP-1F
	for grub-devel@gnu.org; Mon, 01 Jun 2009 06:11:50 -0400
Received: from [199.232.76.173] (port=33006 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB4Ub-0006bx-OZ
	for grub-devel@gnu.org; Mon, 01 Jun 2009 06:11:45 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:50926)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MB4Ua-0004Uy-Jj
	for grub-devel@gnu.org; Mon, 01 Jun 2009 06:11:44 -0400
Received: by bwz5 with SMTP id 5so8168783bwz.42
	for <grub-devel@gnu.org>; Mon, 01 Jun 2009 03:11:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=1ZteKiWOWaYZXtiC/O1o8aTRcx1kJeNjd590Fb+QhR4=;
	b=Mz+7Izu5O+04XuRCfRkdn1C/TaRB4h0ZelJj6bB2jhIdPnk6ik7qWjP5247NOaBE+W
	hEMjKPGf4PYfC116Wax/QE9Jagob9fgLYhvB5O+Kejj3y/93HOTuR0GFj6+wkCAkS0QE
	KhcwRvAH/xoK+BBxfbSk5r8JhNR5ef46rabn4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=pYCUgAEOh+lMPMJKwvVijpKiXMm9LpEXahIl32+y9LGaoNkn/FeCBFTRlXYSPPc+Jn
	QimCTuFbTmSGjEWjvXWm1h8X4Npw3nhD4GJzlNhL+kuZ8dTLdjZI1yJ3z9g2V4GlhESm
	PFKQKY/vytHUjyIYbuaCVAE5xSA8cPUsdom3M=
MIME-Version: 1.0
Received: by 10.204.50.195 with SMTP id a3mr5525602bkg.123.1243851103696; Mon, 
	01 Jun 2009 03:11:43 -0700 (PDT)
In-Reply-To: <7A5F880B-2772-4E4F-AD16-BC861AACC216@mandriva.org>
References: <98CCCF83-70FB-4EC3-A27C-D184D14AB95D@mandriva.org>
	<20090207210244.GL988@thorin>
	<7A5F880B-2772-4E4F-AD16-BC861AACC216@mandriva.org>
Date: Mon, 1 Jun 2009 12:11:43 +0200
Message-ID: <d7ead6de0906010311i7163f9e7n3b5f0ba5d3d450e4@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Mon, 01 Jun 2009 10:11:52 -0000

On Sun, May 3, 2009 at 7:19 PM, Michael Scherer <misc@mandriva.org> wrote:
>
> Le 7 f=E9vr. 09 =E0 22:02, Robert Millan a =E9crit :
>
>> On Mon, Jan 12, 2009 at 10:52:48PM +0100, Michael Scherer wrote:
>>>
>>> Hi,
>>>
>>> Here is the second patch, for hfsx support. This patch replace the
>>> precedent.
>>>
>>> It is slightly more complex, and I didn't tested it on hfsx as I do
>>> not have a proper partition.
>>> But so far, it detect correctly config file on hfsplus.
>>
>> Hi,
>>
>> Thanks for your contribution. =A0Would you be willing to assign copyrigh=
t to
>> the FSF for this? =A0If you're fine with it, please let the FSF copyrigh=
t
>> clerk (CCed) know so he can send you the form.
>
>
> Thanks to some postal problems, it took some months to get the copyright
> assignement
> to me. So, now it is over and I think you can apply the patch, I have
> =A0rediffed against latest svn.
>
> I tried to test it again, just in case, but grub is failling with "menuen=
try
> , command not found." I will investigate a little
> bit more.
>
Hello, thank you for your contribution
 static int
+grub_hfsplus_is_case_insentive (struct grub_hfsplus_data *data)
+{
You can declare this function as inline. This way you also doesn't
need to temporarily save its result for performance
@@ -218,6 +228,7 @@ struct grub_hfsplus_data
   /* This is the offset into the physical disk for an embedded HFS+
      filesystem (one inside a plain HFS wrapper).  */
   int embedded_offset;
+  int catalog_cmp_key;
Where is this used? I see that you set it to a value but don't see you
actually using it
> Here is a updated patch.
>
>
>
> --
> Michael Scherer
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>



--=20
Regards
Vladimir 'phcoder' Serbinenko


