Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIWqp-00031S-Ot
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 19:25:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIWqn-00030W-Gq
	for grub-devel@gnu.org; Wed, 09 Dec 2009 19:25:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIWqj-0002yU-TE
	for grub-devel@gnu.org; Wed, 09 Dec 2009 19:25:45 -0500
Received: from [199.232.76.173] (port=59402 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIWqj-0002yN-Nh
	for grub-devel@gnu.org; Wed, 09 Dec 2009 19:25:41 -0500
Received: from moutng.kundenserver.de ([212.227.17.9]:53685)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NIWqj-0000Wx-5Z
	for grub-devel@gnu.org; Wed, 09 Dec 2009 19:25:41 -0500
Received: from [85.180.4.144] (e180004144.adsl.alicedsl.de [85.180.4.144])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0Lbh4l-1Nm8Vt13Zj-00kk7N; Thu, 10 Dec 2009 01:25:38 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4B203295.2020102@gmail.com>
References: <4B1D3D7E.5000909@gmail.com>
	<20091207192128.GG6439@riva.ucam.org> <20091209215253.GH7093@thorin>
	<4B20225C.40807@gmail.com> <1260398055.2881.14.camel@fz.local>
	<4B203295.2020102@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2009 01:25:37 +0100
Message-ID: <1260404737.2881.27.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.29.3 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+wcGDQWVrTYgYCD0iT915MiqX98euaFtgPluW
	uuTAOQOAXLnijPtxdj6NhXH/4cy93ADDF2AjzUOZmnSrVuBumP
	QvFJxrhAOo+He83C8XBjjrYukOBTxx6
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: autogen.sh warnings
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Dec 2009 00:25:46 -0000

Am Mittwoch, den 09.12.2009, 17:28 -0600 schrieb Bruce Dubbs:
> Felix Zielcke wrote:
> > Am Mittwoch, den 09.12.2009, 16:19 -0600 schrieb Bruce Dubbs:
> >> config.guess, config.sub, missing, mkinstalldirs, and install-sh
> are 
> >> only copied from /usr/share/automake-<version> as a part of
> automake. 
> >> AFAICT, they are not used in GRUB.  I'm pretty sure they are the
> same
> >> on 
> >> all architectures, but I could be wrong about that. 
> > 
> > config.guess and config.sub are used by configure.
> 
> Called yes, and it will give errors if not present, but is the output 
> used?  Looking at configure, I don't think so.

Just looking at the second result for searching config.guess in
configure makes it pretty clear for what they're used:

$SHELL "$ac_aux_dir/config.sub" sun4 >/dev/null 2>&1 ||
  as_fn_error "cannot run $SHELL $ac_aux_dir/config.sub" "$LINENO" 5

{ $as_echo "$as_me:${as_lineno-$LINENO}: checking build system type" >&5
$as_echo_n "checking build system type... " >&6; }
if test "${ac_cv_build+set}" = set; then :
  $as_echo_n "(cached) " >&6
else
  ac_build_alias=$build_alias
test "x$ac_build_alias" = x &&
  ac_build_alias=`$SHELL "$ac_aux_dir/config.guess"`
test "x$ac_build_alias" = x &&
  as_fn_error "cannot guess build type; you must specify one" "$LINENO" 5
ac_cv_build=`$SHELL "$ac_aux_dir/config.sub" $ac_build_alias` ||
  as_fn_error "$SHELL $ac_aux_dir/config.sub $ac_build_alias failed" "$LINENO" 5
[...]
build=$ac_cv_build

The output of ./config.sub $(./config.guess) is used as build system
type, if you don't use --build option.


-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



