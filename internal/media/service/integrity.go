package service

import "context"

type HashRepository interface {
	GetMediaHash(
		ctx context.Context,
		mediaID string,
	) (string, error)
}

type Verifier struct {
	repo HashRepository
}

func NewVerifier(
	repo HashRepository,
) *Verifier {

	return &Verifier{
		repo: repo,
	}
}
