Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YGpum-0001EN-3z
	for mharc-grub-devel@gnu.org; Thu, 29 Jan 2015 09:17:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57270)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YGpuj-0001E5-KW
	for grub-devel@gnu.org; Thu, 29 Jan 2015 09:17:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YGpui-0000NU-Hu
	for grub-devel@gnu.org; Thu, 29 Jan 2015 09:17:45 -0500
Received: from mail-ie0-x231.google.com ([2607:f8b0:4001:c03::231]:58490)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1YGpui-0000NO-Bp
	for grub-devel@gnu.org; Thu, 29 Jan 2015 09:17:44 -0500
Received: by mail-ie0-f177.google.com with SMTP id vy18so34027463iec.8
	for <grub-devel@gnu.org>; Thu, 29 Jan 2015 06:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=J4heWOy7C4IJBs6ICiKtCYuUtdP8+5lpr1lRb8bnvGs=;
	b=IxJ9Minc6W0JMwoUfd8WQnnBD2yTiJiW7SWxqWOpiinop1Uaa2g+BjsYTwR0ax24Rj
	RL1cB+xL6nY9Hj8/jPxwENoFzGoDPgfO7qmDZlNP5quX+BxFPIqykbweArwIVMi9aRf4
	MUDRqjOmUhHRfjCVXIJkXmtefSiPTUTa+gnuzddA31vr8gjXQi3AByw+Ibi7C4//Udwu
	1IbfWX38aRfRSNIo1jI0pj4Qi2H8M6GLQ6r+pGSNGLssgG219NJ3lL2lrJgGgqjs/0p+
	oefd6OwUcsskf+3/zMOe7Yn/YK+Qz8MiSSR85jhhEfa/4y68UeOcPAO0/khVlVSpg9vg
	IG/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=J4heWOy7C4IJBs6ICiKtCYuUtdP8+5lpr1lRb8bnvGs=;
	b=X7TthQyz/6X8lx4pijUZ+SuWBV3xgCZdLBQD4PD/umhFn5eYV7M9g5giolycgCJah0
	+ScsOhk5Ikel9j/tSG3Txj1Y6zU58mp1pd856ah/MF+YpfA3lUZo0G67je5aDQqRv0Q1
	f2MDNQyO/lMrbSDumxk6SbmbjXFkPy4uI5Du5U1UDplBy8FMLDgxm9bmtlOxii+lGl/G
	LBIgZ02QtVamVnJ0v8UZ0/0W48c2EyeFn35wsMOkUtdn8jalYGJ2MEryyqgYJBYas5GW
	ISNmn1rEyBKeT5yAlFLVYOFKcqCLMrBZDaoHWTjRWuuFebrMQCwTuGwFeotyT0BFVhmK
	BpBQ==
X-Gm-Message-State: ALoCoQm9J69rMU9r13gEkqvn06z8Q6tPdGEj8nWmm4/s9xXqaZH4eZlNNAFOi3csFMK1Za9xEak+
MIME-Version: 1.0
X-Received: by 10.50.66.171 with SMTP id g11mr292257igt.49.1422541063107; Thu,
	29 Jan 2015 06:17:43 -0800 (PST)
Received: by 10.64.76.2 with HTTP; Thu, 29 Jan 2015 06:17:42 -0800 (PST)
Received: by 10.64.76.2 with HTTP; Thu, 29 Jan 2015 06:17:42 -0800 (PST)
In-Reply-To: <CAA91j0X_WEXP8iN+iiizwdyijyvudw9M1E=sGm5v2V3-+Ct+0A@mail.gmail.com>
References: <CAA91j0X_WEXP8iN+iiizwdyijyvudw9M1E=sGm5v2V3-+Ct+0A@mail.gmail.com>
Date: Thu, 29 Jan 2015 06:17:42 -0800
Message-ID: <CADtfRCWC4-mQJPsivzu9r7xbzHkhi_3pVj=7Mc2DaUOk3MU6yw@mail.gmail.com>
Subject: Re: test command and signature checks
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bdc08a6bed991050dcb265f
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::231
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
X-List-Received-Date: Thu, 29 Jan 2015 14:17:46 -0000

--047d7bdc08a6bed991050dcb265f
Content-Type: text/plain; charset=UTF-8

On Jan 29, 2015 1:19 AM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:
>
> What sematic of file tests should be? I think they should just test
> file existence; this already happens for compressed files that checks
> that on-disk file size, not uncompressed. I think same should apply to
> signature checks.
>

Where the alternative is that an existence check will only succeed if a
file has a corresponding (and verifiable) .sig?

I think existence-only is the right semantics because verify_detached can
be used to achieve the signature-check in a standalone fashion.

(I.e., the existing behavior of test and verify_detached seems correct to
me.)

> May be file checks should simply disable all filters unconditionally
> to become more lightweight.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--047d7bdc08a6bed991050dcb265f
Content-Type: text/html; charset=UTF-8

<p dir="ltr">On Jan 29, 2015 1:19 AM, &quot;Andrei Borzenkov&quot; &lt;<a href="mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; What sematic of file tests should be? I think they should just test<br>
&gt; file existence; this already happens for compressed files that checks<br>
&gt; that on-disk file size, not uncompressed. I think same should apply to<br>
&gt; signature checks.<br>
&gt;</p>
<p dir="ltr">Where the alternative is that an existence check will only succeed if a file has a corresponding (and verifiable) .sig?</p>
<p dir="ltr">I think existence-only is the right semantics because verify_detached can be used to achieve the signature-check in a standalone fashion.</p>
<p dir="ltr">(I.e., the existing behavior of test and verify_detached seems correct to me.)<br></p>
<p dir="ltr">&gt; May be file checks should simply disable all filters unconditionally<br>
&gt; to become more lightweight.<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href="https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--047d7bdc08a6bed991050dcb265f--

