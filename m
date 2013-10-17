Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VWsIq-0002Xl-PB
	for mharc-grub-devel@gnu.org; Thu, 17 Oct 2013 14:28:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53783)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VWsIn-0002Xd-52
	for grub-devel@gnu.org; Thu, 17 Oct 2013 14:28:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VWsIl-0007Np-Ri
	for grub-devel@gnu.org; Thu, 17 Oct 2013 14:28:05 -0400
Received: from mail-ie0-x22c.google.com ([2607:f8b0:4001:c03::22c]:45796)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VWsIl-0007Nh-Jw
	for grub-devel@gnu.org; Thu, 17 Oct 2013 14:28:03 -0400
Received: by mail-ie0-f172.google.com with SMTP id tp5so4702897ieb.3
	for <grub-devel@gnu.org>; Thu, 17 Oct 2013 11:28:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=gTqldHwuJK1jo5a9i0bV9sLBNkAYzaLkLoUPJJjDfnc=;
	b=gLLpYaDZYWCKDGjTPTh8UhFfGw6Zbpq9T0qpjtPcLjsIjMawHzCaaQHd9TY/1DJR9C
	ceIYYu3ABczDOuK2NxnqEe9y7QDRXnf0R35ZHyXfyiLUNF9eSuUOcZ1V/i9YMErOZ5JE
	kGIgMSus9hQQGlthcwy7tPxkI8U3FdG3LVQHATtPvHyn80xm/qCKe9y3i/enN6p0Y78L
	8YG4TSV05P0Wc7IC1MKXRkflWUX5mhwKvfIKizOKMpiH7M7RTASNOIpRX2RoEo96cM2i
	dNuiPp3rbKOSBgY+Tc6xn56jnN9IEdq3vX9mKTztFvno1l0iY12yZMxCDQy0FnymIghY
	521A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to
	:content-type;
	bh=gTqldHwuJK1jo5a9i0bV9sLBNkAYzaLkLoUPJJjDfnc=;
	b=bS5Vm13bMrzZPSmtpEDH5cWwPL7HbxKFz20sO/0J5Ikhu7v9VFVqmFR0fyI9oB5lrm
	lc+39ist7HEx3PL31MzqR74yjW33blSw5hdRXBaq65Quf9xktdRA3A5ZuNADcKmlpcNV
	L2UZkvUn0h5FqgtNaKcUvvSoUBDhC/gQaPRoLElzZa33NsD6JDW6eptm2FYtR7aHbtdu
	PfJtDFpRv6zQ7NyF9kmfFC1c9rBKklGudAnKQ4TxOE1XDj3tclJLTgE953UMmpR8Yda1
	D7DX7Ks4ABpNDJIhjTOhnYdkf/5FA31m3sL2QpwZvogknK4EH9k5DjyVsslgUk0FLEtO
	wyCQ==
X-Gm-Message-State: ALoCoQmaQVEArjRoldBoUr/qaZfct4G6oxi/wkbR7w0ZYu7zdslKWKOMqujTlUU9JIIn0CZ2XIvo1SVUm0XxVyB6ymB/uMiComGaO2/s386dcrTbcmajaHHRMF27nSPK1LHjO9D/cFymk/YbxLPNxZnZocV962XYytQd2Q05+zK49InVt366g1ztdAUuDWrAzWiK7Fn2tl1y
MIME-Version: 1.0
X-Received: by 10.50.103.6 with SMTP id fs6mr27450644igb.16.1382034482692;
	Thu, 17 Oct 2013 11:28:02 -0700 (PDT)
Received: by 10.64.232.9 with HTTP; Thu, 17 Oct 2013 11:28:02 -0700 (PDT)
Date: Thu, 17 Oct 2013 11:28:02 -0700
Message-ID: <CADtfRCUUA_h4+VmoBiSj+qX2FD-XrQMqFcW8nSboo0ZoRNGyZA@mail.gmail.com>
Subject: RFC: should the 'trust' and 'verify_detached' commands respect
	'check_signatures=enforce'?
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b2e0abb68a72204e8f3fa7a
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22c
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
X-List-Received-Date: Thu, 17 Oct 2013 18:28:07 -0000

--047d7b2e0abb68a72204e8f3fa7a
Content-Type: text/plain; charset=ISO-8859-1

Presently the 'trust' and 'verify_detached' commands disable all filters
(e.g., verify.c:grub_cmd_trust() calls grub_file_filter_disable_all()) when
opening a file containing a public key (note the distinction from
verify_detached implicitly using an already-loaded key).  This makes it
cumbersome to construct a public key hierarchy at boot time, by loading
other signed public keys.  To do this securely, the author of grub.cfg
would need to explicitly invoke 'verify_detached' (using an implicit public
key that was embedded in core.img using "grub-mkimage --pubkey") and check
the return value before invoking 'trust'.

Arguments in favor of trust respecting 'check_signatures=enforce' (i.e.,
making a change):
* Consistency with behavior in nearly all other file-opening scenarios when
check_signatures=enforce
* Results in cleaner grub.cfg files

Arguments against (i.e., leaving things as-is):
* Desired functionality can already be obtained with appropriate script
code in grub.cfg
* Makes it impossible (unless I'm missing something) to experiment with
check_signatures=enforce without first providing a public key using the
--pubkey option to grub-mkimage (and presumably soon grub-install).
* Most users will never look at the C code but will see grub.cfg, and it
may be useful to put the public key validation logic right in front of
their eyes

As I mistakenly assumed that 'trust' *did* respect
'check_signatures=enforce' upon first encountering this code, I tend to
favor the position that this is the preferred functionality.  I think the
right way to proceed is probably:  (1) fix grub-install to support
--pubkey, (2) alter the behavior of 'trust' and 'verify_detached' to
respect 'check_signatures=enforce', and then (3) update the documentation
to make this clear.

As mentioned, the desired functionality can be obtained either way, so as I
currently understand things this is more a matter of aesthetics than
functionality.  Note that grub.cfg files that manually validate public keys
before loading them would continue to behave correctly in the face of these
changes (though their validation efforts would be redundant).

Best,
-Jon

--047d7b2e0abb68a72204e8f3fa7a
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Presently the &#39;trust&#39; and &#39;verify_detached&#39=
; commands disable all filters (e.g., verify.c:grub_cmd_trust() calls grub_=
file_filter_disable_all()) when opening a file containing a public key (not=
e the distinction from verify_detached implicitly using an already-loaded k=
ey). =A0This makes it cumbersome to construct a public key hierarchy at boo=
t time, by loading other signed public keys. =A0To do this securely, the au=
thor of grub.cfg would need to explicitly invoke &#39;verify_detached&#39; =
(using an implicit public key that was embedded in core.img using &quot;gru=
b-mkimage --pubkey&quot;) and check the return value before invoking &#39;t=
rust&#39;.<div>

<br></div><div>Arguments in favor of trust respecting &#39;check_signatures=
=3Denforce&#39; (i.e., making a change):</div><div>* Consistency with behav=
ior in nearly all other file-opening scenarios when check_signatures=3Denfo=
rce</div>
<div>* Results in cleaner grub.cfg files</div>
<div><br></div><div>Arguments against (i.e., leaving things as-is):</div><d=
iv>* Desired functionality can already be obtained with appropriate script =
code in grub.cfg</div><div>* Makes it impossible (unless I&#39;m missing so=
mething) to experiment with check_signatures=3Denforce without first provid=
ing a public key using the --pubkey option to grub-mkimage (and presumably =
soon grub-install).</div>

<div>* Most users will never look at the C code but will see grub.cfg, and =
it may be useful to put the public key validation logic right in front of t=
heir eyes<br></div><div><br></div><div>As I mistakenly assumed that &#39;tr=
ust&#39; *did* respect &#39;check_signatures=3Denforce&#39; upon first enco=
untering this code, I tend to favor the position that this is the preferred=
 functionality. =A0I think the right way to proceed is probably: =A0(1) fix=
 grub-install to support --pubkey, (2) alter the behavior of &#39;trust&#39=
; and &#39;verify_detached&#39; to respect &#39;check_signatures=3Denforce&=
#39;, and then (3) update the documentation to make this clear.</div>

<div><br></div><div>As mentioned, the desired functionality can be obtained=
 either way, so as I currently understand things this is more a matter of a=
esthetics than functionality. =A0Note that grub.cfg files that manually val=
idate public keys before loading them would continue to behave correctly in=
 the face of these changes (though their validation efforts would be redund=
ant).</div>
<div><br></div><div>Best,</div><div>
-Jon</div></div>

--047d7b2e0abb68a72204e8f3fa7a--

