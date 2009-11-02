Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4xeE-0003YK-VF
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2009 09:12:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4xeD-0003X4-Lz
	for grub-devel@gnu.org; Mon, 02 Nov 2009 09:12:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4xe8-0003PE-EY
	for grub-devel@gnu.org; Mon, 02 Nov 2009 09:12:40 -0500
Received: from [199.232.76.173] (port=52874 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4xe8-0003Ok-6K
	for grub-devel@gnu.org; Mon, 02 Nov 2009 09:12:36 -0500
Received: from mail-px0-f189.google.com ([209.85.216.189]:46035)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1N4xe7-0000HL-SZ
	for grub-devel@gnu.org; Mon, 02 Nov 2009 09:12:36 -0500
Received: by pxi27 with SMTP id 27so3395961pxi.25
	for <grub-devel@gnu.org>; Mon, 02 Nov 2009 06:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ZHbObErTuAbFeC3AVRvdPbOBzGqZ/kNyC0vAOMtVpKE=;
	b=J1unKZLW9MWcgPtVz4n707aRa8zRysupyHfdlSw8eqBbhVKjECGBEwSp6buxM8na+s
	Tn5pW+TJgePwvuxaiwXqtl60pUCZDe8vc5Esi1Fv97CrSuV6QsczsOZy5KDowvGxQtXe
	AbdvFsXNzyf9kUSOpMAtso7Rpln7ss9WpSqcE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=yG/B96E27BvFjpTcP2AZ4X8JWOSgr4Rs6pAmVHxrnk0cQzNtG82BkDfuzAwUPpMmWS
	oX3Q7PlGdM7zISj34KC2XJ4P6oSXggcWlp6+9abitnhibAc3mZLw6X2drQgZtpk5tPI9
	1VhUMfIPo6D1p0pdM7aTbT9KCmlHuLUq8+aM0=
MIME-Version: 1.0
Received: by 10.142.152.30 with SMTP id z30mr740964wfd.161.1257171154786; Mon, 
	02 Nov 2009 06:12:34 -0800 (PST)
In-Reply-To: <20091102134755.GB7765@thorin>
References: <d019d53c0911011054w24c3b28au8ab2e54fc85e28c2@mail.gmail.com>
	<20091101215809.GA10489@thorin>
	<d019d53c0911011651k15b4bdachb6246ba277ee294b@mail.gmail.com>
	<20091102134755.GB7765@thorin>
Date: Mon, 2 Nov 2009 19:42:34 +0530
Message-ID: <d019d53c0911020612o323ba251qe97942abefc70593@mail.gmail.com>
From: BVK <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: On grub_strchr implementation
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
X-List-Received-Date: Mon, 02 Nov 2009 14:12:41 -0000

On Mon, Nov 2, 2009 at 7:17 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> Please see the commit I did yesterday. =A0Does this suffice?
>

Yes, it is sufficient.



--=20
bvk-chaitanya


