Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KE72q-0004xH-IE
	for mharc-grub-devel@gnu.org; Wed, 02 Jul 2008 14:27:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KE72o-0004wC-LK
	for grub-devel@gnu.org; Wed, 02 Jul 2008 14:27:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KE72m-0004vS-UY
	for grub-devel@gnu.org; Wed, 02 Jul 2008 14:27:06 -0400
Received: from [199.232.76.173] (port=57763 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KE72m-0004vO-NJ
	for grub-devel@gnu.org; Wed, 02 Jul 2008 14:27:04 -0400
Received: from rv-out-0708.google.com ([209.85.198.243]:19153)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KE72m-0000rg-Fs
	for grub-devel@gnu.org; Wed, 02 Jul 2008 14:27:04 -0400
Received: by rv-out-0708.google.com with SMTP id k29so553195rvb.6
	for <grub-devel@gnu.org>; Wed, 02 Jul 2008 11:27:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=YJ3smaWJ4dwEi7VRfVbMFpLG5j0dkUhBCbaV1t5zeGo=;
	b=jcfDlm1BDn0wvDK8jowIonhaQO3Y6DnKJNdBVD5c/g/fDDmferlMeXQvWa/fDL08uL
	tUzIYh2pni3vVc595LQbbY3GT4ycImjGWVxzw/C6qPWLI5f/AoLhbUjYHu3RZeAfRw5D
	eXLrHdsrW0f0R5YtM40euCaavXW7w0DEOeJn8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=JFCdUaUH8mhyUnYr5Cb2bsyh39tCU3cObgedUxkXmNaQxEdI6KypLj5THlir2XIXoV
	cRHm4GhFuFoK+CHmMJB4KgEIWk9I8N6NxGEJXxgKEApYvkPLsXJmwK46l6ik/e3fIm1c
	rYqLjloN/sr4GhVCl7aKYsOad4nE3a90vmy4I=
Received: by 10.141.194.11 with SMTP id w11mr4537261rvp.228.1215023222839;
	Wed, 02 Jul 2008 11:27:02 -0700 (PDT)
Received: by 10.141.66.21 with HTTP; Wed, 2 Jul 2008 11:27:02 -0700 (PDT)
Message-ID: <ca0f59980807021127r5b9112dej8ac6882e222dcfbd@mail.gmail.com>
Date: Thu, 3 Jul 2008 02:27:02 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <486BBFFC.3070907@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <ca0f59980807020639k4df0aa77r910560938b198284@mail.gmail.com>
	<486BBFFC.3070907@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] LZMA support in i386-pc kernel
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
X-List-Received-Date: Wed, 02 Jul 2008 18:27:06 -0000

On Thu, Jul 3, 2008 at 1:50 AM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wrot=
e:
>> properties: lc =3D 3 lp =3D 0 pb =3D 2
>> memory requirement for the decoder: 15980 bytes
>
> Can we probe for best values and then use always the best? Perhaps embed
> them as constants to boot code?

Hi,

These are the default value of lzma, they are tricky to set, and not
much can be gained by adjusting them anyway. Inside the boot code, I
already use constant for these value, although it can also uses
variable if macro FIXED_PROPS is not defined.

--=20
Bean


